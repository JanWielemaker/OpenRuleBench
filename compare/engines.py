#!/usr/bin/env python3
"""Compare more engines on OpenRuleBench.

Runs the rules of the XSB programs on other engines, on the data and with the
limits used by compare.py.  engines/convert.pl translates rules and data to
the syntax of each engine.  XSB and SWI-Prolog run as they do for compare.py.
"""

import argparse
import concurrent.futures as cf
import json
import os
import queue
import re
import shutil
import statistics
import subprocess
import sys

import compare as base

HERE = base.HERE
CONVERT = os.path.join(HERE, 'engines', 'convert.pl')
NATIVE = ('xsb', 'swi')
# Evaluate the query top-down, using tabling
TOP_DOWN = NATIVE + ('yap', 'picat', 'ciao', 'jena')

# Programs that use rules that only make sense top-down.  The other engines
# use the rules from another program.
RULES = {'recursion/xsb/tc_bf': 'recursion/xsb/tc'}

# The answers are written by different engines: also ignore double quotes and
# escapes.
base.DIGEST = base.DIGEST.replace("| sorted |", "| tr -d '\"\\\\' | sorted |")


class Engine:
    """How to run one engine.

    ext      extension of the program
    run      shell command to compute all answers
    check    shell command that also creates orb_answers.txt
    version  option to get the version
    prepare  shell command to compile the rules (without data).  Not timed
    lang     language for convert.pl if it is not the name of the engine

    In the commands, {exe}, {pred} (predicate of the query), {memory} (GB) and
    {magic} (see magic()) are replaced.
    """

    def __init__(self, exe, ext, run, check=None, version='--version',
                 prepare=None, lang=None):
        self.exe = os.path.expanduser(exe)
        self.ext = ext
        self.run = run
        self.check = check or run
        self.version = version
        self.prepare = prepare
        self.lang = lang

    def available(self):
        return shutil.which(self.exe) is not None


class JavaEngine(Engine):
    """Jena and Drools.  The libraries are downloaded by Maven, see README.md.
    The Java code is compiled before the run, the rules are not."""

    def __init__(self, name, driver):
        self.lib = os.path.join(base.WORK, 'java', name, 'lib')
        self.name = name
        # Many threads need more address space than --memory allows
        run = ("MALLOC_ARENA_MAX=2 {exe} -XX:ActiveProcessorCount=1 "
               "-Xmx{memory}g -XX:+UseSerialGC -cp '%s/*:classes' %s "
               "{pred}" % (self.lib, driver))
        super().__init__('java', {'jena': 'rules', 'drools': 'drl'}[name],
                         run, run + ' check',
                         prepare="bash '%s' %s '%s'" % (
                             os.path.join(HERE, 'engines', 'java', 'build.sh'),
                             name, self.lib))

    def available(self):
        return super().available() and os.path.isdir(self.lib)

    def get_version(self):
        for f in os.listdir(self.lib):
            m = re.match(r'(jena|drools)-core-([\d.]+)\.jar', f)
            if m:
                java = subprocess.run([self.exe, '--version'], text=True,
                                      stdout=subprocess.PIPE).stdout
                return '%s, %s' % (m.group(2), java.split('\n')[0])
        return 'unknown'


# clingo exits with 10, 20 or 30 if it is successful
CLINGO_OK = 'rc=$?; [ $rc -eq 10 -o $rc -eq 30 ] && echo done > orb_done.txt'

# The raw answers are the arguments, separated by commas
RAW = "sed 's/^/{pred}(/; s/$/)/' {raw} > orb_answers.txt; "
DONE = ' && echo done > orb_done.txt'
SOUFFLE = '~/3rdparty/souffle-install/bin/souffle'


def magic(case):
    """Option for Souffle to only compute what the query needs.  This makes
    queries without a bound argument up to three times slower."""
    return "--magic-transform='*'" if re.search(r'[(,]\s*[^_A-Z\s]',
                                                case.query) else ''


FLOWLOG = '~/3rdparty/flowlog/target/release/flowlog-compiler'
NEMO = '~/3rdparty/nemo/nemo_v0.10.1_x86_64-unknown-linux-gnu/nmo'

ENGINES = {
    'clingo': Engine('clingo', 'lp', '{exe} -V0 prog.lp; ' + CLINGO_OK,
                     "{exe} -V0 --out-ifs='\\n' prog.lp > orb_raw.txt; "
                     + CLINGO_OK + "; grep -v '^SATISFIABLE$' orb_raw.txt | "
                     "grep . > orb_answers.txt"),
    'picat': Engine('picat', 'pi', '{exe} prog.pi'),
    'ciao': Engine('~/3rdparty/ciao/build/bin/ciaoc', 'pl',
                   '{exe} -o prog prog.pl && ./prog', version='--help'),
    'yap': Engine('yap', 'pl', '{exe} -L prog.pl'),
    'souffle': Engine(SOUFFLE, 'dl', '{exe} -j1 {magic} prog.dl' + DONE,
                      '{exe} -j1 {magic} prog.dl && ' +
                      RAW.replace('{raw}', 'orb_raw.txt') + 'true' + DONE),
    'souffle-c': Engine(SOUFFLE, 'dl', './prog -j1' + DONE,
                        './prog -j1 && ' +
                        RAW.replace('{raw}', 'orb_raw.txt') + 'true' + DONE,
                        prepare='{exe} -j1 {magic} -o prog prog.dl', lang='souffle'),
    'nemo': Engine(NEMO, 'rls', '{exe} --export none prog.rls' + DONE,
                   '{exe} -o -D . prog.rls && ' +
                   RAW.replace('{raw}', 'orb_raw.txt') + 'true' + DONE),
    # Use the runtime from the same source tree as the compiler.  Crates are
    # downloaded by cargo.
    'flowlog': Engine(FLOWLOG, 'dl', './prog -w 1' + DONE,
                      './prog -w 1 && ' +
                      RAW.replace('{raw}', 'orb_raw.txt') + 'true' + DONE,
                      prepare="FLOWLOG_RUNTIME_PATH=$(dirname {exe})/../../"
                              "flowlog-runtime {exe} prog.dl -F . -D . "
                              "-o ./prog --str-intern -T '%s'" %
                              os.path.join(base.WORK, 'flowlog-target')),
    'jena': JavaEngine('jena', 'OrbJena'),
    'drools': JavaEngine('drools', 'OrbDrools'),
}

DEFAULT_TESTS = [r'^recursion/', r'^large-joins/(?!join_duplicate)',
                 r'^stratified-negation/']


def data_file(case):
    """Facts used by a case of compare.py or `-`"""
    m = re.search(r"load_dyn\w*\('?([^')]*)'?\)", case.load)
    if not m:
        return '-'
    for src, name in case.files:
        if name in (m.group(1), m.group(1) + '.P'):
            return os.path.join(base.DATA, src)
    return m.group(1)


def rundir(opts, case, name, mode):
    return os.path.join(opts.rundir, re.sub(r'[^\w.-]', '_', case.name),
                        '%s-%s' % (name, mode))


def convert(opts, case, name, mode):
    """Create the program.  Not timed.  Returns None if the engine cannot
    run it."""
    engine = ENGINES[name]
    program = '%s/%s' % (case.directory, case.program)
    if name not in TOP_DOWN:
        program = RULES.get(program, program)
    cwd = rundir(opts, case, name, mode)
    shutil.rmtree(cwd, ignore_errors=True)
    os.makedirs(cwd)
    proc = subprocess.run(
        [opts.swipl, '-f', 'none', '--stack_limit=16g', CONVERT,
         engine.lang or name,
         os.path.join(base.ROOT, program + '.P'),
         case.query, data_file(case), mode,
         os.path.join(cwd, 'prog.' + engine.ext)],
        stdin=subprocess.DEVNULL, stderr=subprocess.PIPE, text=True)
    if proc.returncode == 3 and 'orb_unsupported' in proc.stderr:
        return None
    if proc.returncode != 0:
        raise RuntimeError('%s %s: %s' % (name, case.name, proc.stderr))
    if engine.prepare:
        with open(os.path.join(cwd, 'orb_prepare.txt'), 'w') as log:
            subprocess.run(['bash', '-c',
                            engine.prepare.format(exe=engine.exe,
                                                  magic=magic(case))],
                           cwd=cwd, check=True, stdin=subprocess.DEVNULL,
                           stdout=log, stderr=log, timeout=900)
    return cwd


def try_convert(opts, case, name, mode):
    """As convert(), but returns a status: a problem with one program must
    not stop the others."""
    try:
        cwd = convert(opts, case, name, mode)
    except (RuntimeError, OSError, subprocess.SubprocessError) as ex:
        print('Cannot prepare %s %s: %s' % (name, case.name, ex),
              file=sys.stderr, flush=True)
        return 'error'
    return 'unsupported' if cwd is None else 'ok'


def execute(opts, case, name, mode, cpu, timeout):
    engine = ENGINES[name]
    cwd = rundir(opts, case, name, mode)
    for f in 'orb_done.txt', 'orb_answers.txt':
        if os.path.exists(os.path.join(cwd, f)):
            os.unlink(os.path.join(cwd, f))
    script = engine.run if mode == 'time' else engine.check
    script = script.format(exe=engine.exe, pred=case.query.split('(')[0],
                           memory=opts.memory, magic=magic(case))
    res = base.execute(opts, ['bash', '-c', script],
                       cwd, cpu, timeout)
    text = base.read(os.path.join(cwd, 'orb_output.txt'))
    m = re.search(r'orb_query_ms ([\d.]+)', text)
    res['query_cpu'] = float(m.group(1)) / 1000 if m else None
    if res['status'] == 'error':
        res['log'] = cwd
    return res


def files(opts, case, name):
    return set(os.listdir(rundir(opts, case, name, 'time')))


def remove_new_files(opts, case, name, keep):
    """Remove what a previous run created.  Notably Ciao does not compile the
    program again if it finds the result of an earlier run."""
    for f in files(opts, case, name) - keep:
        os.unlink(os.path.join(rundir(opts, case, name, 'time'), f))


def time_case(opts, case, names, cpus):
    """Run all engines on one core.  Total time is that of the process"""
    foreign = [n for n in names if n not in NATIVE]
    prepared = {n: try_convert(opts, case, n, 'time') for n in foreign}
    names = [n for n in names if prepared.get(n, 'ok') == 'ok']
    created = {n: files(opts, case, n) for n in names if n in foreign}
    cpu = cpus.get()
    runs = {n: [] for n in names}
    try:
        for i in range(opts.repeat):
            for name in names if i % 2 == 0 else reversed(names):
                if runs[name] and runs[name][-1]['status'] != 'ok':
                    continue
                if name in NATIVE:
                    res = base.timed_run(opts, case, name, i, cpu)
                else:
                    remove_new_files(opts, case, name, created[name])
                    res = execute(opts, case, name, 'time', cpu, opts.timeout)
                runs[name].append(res)
    finally:
        cpus.put(cpu)
    res = {n: {'status': status, 'runs': 0}
           for n, status in prepared.items() if status != 'ok'}
    for name, rs in runs.items():
        res[name] = dict(rs[-1], runs=len(rs))
        if res[name]['status'] == 'ok':
            for key in 'process_cpu', 'query_cpu', 'rss_mb':
                values = [r[key] for r in rs if r.get(key) is not None]
                res[name][key] = statistics.median(values) if values else None
        if name in foreign and res[name]['status'] != 'error':
            shutil.rmtree(rundir(opts, case, name, 'time'),
                          ignore_errors=True)
    return res


def check_case(opts, case, names, reuse):
    """Digest of the answers.  SWI-Prolog as run by compare.py is the
    reference."""
    res = {'swi': reuse.check('swi', case) or
           base.check_run(opts, case, 'swi')}
    for name in names:
        if name in NATIVE:
            continue
        old = reuse.check(name, case)
        if old:
            res[name] = old
            continue
        status = try_convert(opts, case, name, 'check')
        if status != 'ok':
            res[name] = {'status': status}
            continue
        cwd = rundir(opts, case, name, 'check')
        r = execute(opts, case, name, 'check', None, opts.check_timeout)
        if r['status'] == 'ok':
            r.update(base.digest(cwd))
        if r['status'] != 'error':
            shutil.rmtree(cwd, ignore_errors=True)
        res[name] = r
    return res


def verdict(check, name):
    if not check or name not in check:
        return ''
    ref, r = check['swi'], check[name]
    if ref['status'] != 'ok' or r['status'] != 'ok':
        return '?'
    return '' if ref['digest'] == r['digest'] else '!'


def cell(res, name):
    r = res.get(name)
    if r is None:
        return ''
    if r['status'] != 'ok':
        return '-' if r['status'] == 'unsupported' else r['status']
    return '%.2f%s' % (r['process_cpu'], verdict(res.get('check'), name))


def report(info, names, results):
    lines = ['# More engines on OpenRuleBench', '']
    lines += ['- %s: %s' % kv for kv in info.items()]
    lines += ['', 'CPU seconds (median) for the whole run: start, read (and '
              'compile) the rules and data and compute all answers. '
              '`!`: the answers differ from those of SWI-Prolog, `?`: the '
              'answers could not be checked, `-`: the engine does not support '
              'the program.', '']
    lines += ['## Summary', '', 'Geometric mean of the time relative to XSB, '
              'over the cases both completed.', '',
              '| engine | cases | completed | time/XSB | answers differ |',
              '|---|--:|--:|--:|--:|']
    for name in names:
        rs = [r for r in results.values()
              if r.get(name, {}).get('status', 'unsupported') != 'unsupported']
        ratios = [r[name]['process_cpu'] / r['xsb']['process_cpu']
                  for r in rs if r[name]['status'] == 'ok' and
                  r.get('xsb', {}).get('status') == 'ok']
        lines.append('| %s | %d | %d | %s | %d |' % (
            name, len(rs), sum(r[name]['status'] == 'ok' for r in rs),
            '%.2f' % base.geomean(ratios) if ratios else '-',
            sum(verdict(r.get('check'), name) == '!' for r in rs)))
    groups = {}
    for case, res in results.items():
        groups.setdefault(case.split('/')[0], []).append((case, res))
    for test, rows in groups.items():
        lines += ['', '## ' + test, '', '| case | %s |' % ' | '.join(names),
                  '|---|' + '--:|' * len(names)]
        for case, res in rows:
            lines.append('| %s | %s |' % (
                case[len(test) + 1:],
                ' | '.join(cell(res, n) for n in names)))
    return '\n'.join(lines) + '\n'


def engine_version(engine):
    if isinstance(engine, JavaEngine):
        return engine.get_version()
    out = subprocess.run([engine.exe, engine.version], text=True,
                         stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT).stdout
    for line in out.splitlines():
        if re.search(r'\d+\.\d+', line):
            return line.strip()
    return 'unknown'


def main():
    xsb = os.path.expanduser('~/3rdparty/xsb-code/XSB/bin/xsb')
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('tests', nargs='*',
                        help='regular expressions on the case name')
    parser.add_argument('--engines', default=','.join(NATIVE + tuple(ENGINES)))
    parser.add_argument('--xsb', default=os.environ.get(
        'XSB', xsb if os.path.exists(xsb) else 'xsb'))
    parser.add_argument('--swipl', default=os.environ.get('SWIPL', 'swipl'))
    parser.add_argument('--sizes', type=int, default=99, metavar='N',
                        help='only use the N smallest data sets per program')
    parser.add_argument('--repeat', type=int, default=3)
    parser.add_argument('--timeout', type=float, default=120)
    parser.add_argument('--check-timeout', type=float, default=240)
    parser.add_argument('--memory', type=int, default=12, metavar='GB')
    parser.add_argument('--jobs', type=int, default=1)
    parser.add_argument('--check-jobs', type=int, default=4)
    parser.add_argument('--no-check', dest='check', action='store_false')
    parser.add_argument('--seed', type=int, default=1)
    parser.add_argument('--output', default=os.path.join(HERE, 'engines-'
                                                         'results'))
    parser.add_argument('--resume', action='store_true',
                        help='continue an interrupted run from '
                             'OUTPUT.partial.json')
    base.add_reuse_options(parser)
    parser.add_argument('--list', action='store_true')
    opts = parser.parse_args()
    opts.rundir = os.path.join(base.WORK, 'run',
                               'engines-' + os.path.basename(opts.output))
    opts.tabling, opts.keep = 'declared', False     # for compare.py

    names = []
    for name in opts.engines.split(','):
        if name not in NATIVE and name not in ENGINES:
            parser.error('unknown engine: ' + name)
        if name in ENGINES and not ENGINES[name].available():
            print('Skipping %s: not found' % name, file=sys.stderr)
        else:
            names.append(name)

    base.make_data(opts.seed)
    tests = opts.tests or DEFAULT_TESTS
    cases = [c for c in base.all_cases() if c.query and c.size < opts.sizes
             and any(re.search(t, c.name) for t in tests)]
    cases.sort(key=lambda c: c.size)
    if opts.list:
        print('\n'.join(c.name for c in cases))
        return
    if not cases:
        parser.error('no benchmark matches')

    reuse = base.Reuse(opts, parser, names)
    torun = {c.name: [n for n in names if reuse.must_run(n, c)]
             for c in cases}
    results = {c.name: {n: reuse.result(n, c) for n in names
                        if n not in torun[c.name]} for c in cases}
    settings = {k: getattr(opts, k) for k in (
        'xsb', 'swipl', 'timeout', 'check_timeout', 'memory', 'repeat',
        'seed', 'reuse', 'run')}
    settings['engines'] = names
    partial = opts.output + '.partial.json'
    finished = {'time': [], 'check': []}
    if opts.resume:
        with open(partial) as fd:
            state = json.load(fd)
        if state['settings'] != settings:
            sys.exit('%s was made using other settings' % partial)
        results.update((k, v) for k, v in state['results'].items()
                       if k in results)
        finished = state['finished']

    def save(phase, name):
        """Record progress, so an interrupted run can be resumed"""
        finished[phase].append(name)
        with open(partial + '.new', 'w') as fd:
            json.dump({'settings': settings, 'finished': finished,
                       'results': results}, fd, indent=1)
        os.replace(partial + '.new', partial)

    claimed = base.claim_cpus(opts.jobs)
    load = os.getloadavg()[0]
    cpus = queue.Queue()
    for cpu, _lock in claimed:
        cpus.put(cpu)

    info = {'XSB': base.version([opts.xsb, '--version']),
            'SWI-Prolog': base.version([
                opts.swipl, '-f', 'none', '-g', "current_prolog_flag("
                "version_git,V)->writeln(V);current_prolog_flag(version,V),"
                "writeln(V)", '-t', 'halt'])}
    for name in names:
        if name in ENGINES:
            info[name] = engine_version(ENGINES[name])
    info['Runs'] = '%d per engine, %d case(s) at a time, one core each' % (
        opts.repeat, opts.jobs)
    info['Limits'] = '%g s, %d GB' % (opts.timeout, opts.memory)
    info['Load at start'] = '%.1f' % load
    info['Data seed'] = opts.seed
    reuse.verify(info, {n: {'xsb': 'XSB', 'swi': 'SWI-Prolog'}.get(n, n)
                        for n in names}, cases)

    def progress(what, n, total, name):
        print('[%s %d/%d] %-50s %s' % (what, n, total, name, ' '.join(
            '%s %s' % (e, cell(results[name], e) or '-') for e in names)),
              flush=True)

    with cf.ThreadPoolExecutor(opts.jobs) as pool:
        tasks = {pool.submit(time_case, opts, c, torun[c.name], cpus): c.name
                 for c in cases if torun[c.name] and
                 c.name not in finished['time']}
        for n, task in enumerate(cf.as_completed(tasks), 1):
            results[tasks[task]].update(task.result())
            save('time', tasks[task])
            progress('time', n, len(tasks), tasks[task])
    if opts.check:
        with cf.ThreadPoolExecutor(opts.check_jobs) as pool:
            tasks = {}
            for c in cases:
                if c.name in finished['check']:
                    continue
                ok = [n for n in names if results[c.name][n]['status'] == 'ok']
                tasks[pool.submit(check_case, opts, c, ok, reuse)] = c.name
            for n, task in enumerate(cf.as_completed(tasks), 1):
                results[tasks[task]]['check'] = task.result()
                save('check', tasks[task])
                progress('check', n, len(tasks), tasks[task])

    with open(opts.output + '.json', 'w') as fd:
        json.dump({'info': info, 'results': results}, fd, indent=1)
    text = report(info, names, results)
    with open(opts.output + '.md', 'w') as fd:
        fd.write(text)
    if os.path.exists(partial):
        os.remove(partial)
    print('\n' + text[text.index('## Summary'):].split('\n\n## ')[0])
    print('\nDetails: %s.md' % opts.output)


if __name__ == '__main__':
    main()
