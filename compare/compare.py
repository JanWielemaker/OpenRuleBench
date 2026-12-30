#!/usr/bin/env python3
"""Compare XSB and SWI-Prolog on OpenRuleBench.

Both engines run the *same* program text (from <test>/xsb/) on the *same*
data files.  See README.md for what is done to keep the comparison fair.
"""

import argparse
import concurrent.futures as cf
import ctypes
import fcntl
import glob
import json
import os
import queue
import re
import resource
import shutil
import signal
import statistics
import subprocess
import sys
import tarfile
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
WORK = os.path.join(HERE, 'work')
DATA = os.path.join(WORK, 'data')
ENGINES = ('xsb', 'swi')

# --------------------------------------------------------------------------
# Data
# --------------------------------------------------------------------------

GENERATORS = [
    ('recursion', 'tc-and-sg.py'),
    ('large-joins', 'join.py'),
    ('stratified-negation', 'sg.py'),
    ('stratified-negation', 'win.py'),
    ('nonstratified-negation', 'win.py'),
    ('nonstratified-negation', 'magicset.py'),
    ('indexing', 'data-gen.py'),
]

ARCHIVES = [
    ('recursion', 'wine_data.tgz'),
    ('large-joins', 'dblp_data.tgz'),
    ('large-joins', 'mondial_data.tgz'),
    ('wordnet', 'data.tgz'),
]


def run_generator(test, script, seed):
    out = os.path.join(DATA, test)
    env = dict(os.environ, ORB_SEED=str(seed), PYTHONDONTWRITEBYTECODE='1')
    subprocess.run([sys.executable, os.path.join(ROOT, test, 'data', script),
                    'xsb'], cwd=out, env=env, check=True,
                   stdout=subprocess.DEVNULL)


def unpack(test, archive):
    with tarfile.open(os.path.join(ROOT, test, 'data', archive)) as tar:
        tar.extractall(os.path.join(DATA, test), filter='data')


def make_data(seed):
    """Generate all data once, in parallel; both engines read these files."""
    stamp = os.path.join(DATA, 'seed')
    if os.path.exists(stamp) and open(stamp).read() == str(seed):
        return
    shutil.rmtree(DATA, ignore_errors=True)
    for test in {t for t, _ in GENERATORS + ARCHIVES}:
        os.makedirs(os.path.join(DATA, test))
    with cf.ThreadPoolExecutor() as pool:
        jobs = [pool.submit(run_generator, t, s, seed) for t, s in GENERATORS]
        jobs += [pool.submit(unpack, t, a) for t, a in ARCHIVES]
        jobs += [pool.submit(make_lubm)]
        for job in jobs:
            job.result()
    with open(stamp, 'w') as fd:
        fd.write(str(seed))


def make_lubm(univs=10):
    import lubm
    out = os.path.join(DATA, 'lubm')
    os.makedirs(out)
    lubm.generate(os.path.join(ROOT, 'lubm', 'LUBM_Data_Generator', 'uba1.7',
                               'classes'), out, univs)


# --------------------------------------------------------------------------
# Benchmarks
# --------------------------------------------------------------------------

class Case:
    """One program on one data set.

    goal   runs the benchmark; the program itself measures and reports time
    load   goal that only loads the data (for the answer check)
    query  goal whose answers must be the same on both engines
    files  data files the program expects in its own directory
    """

    def __init__(self, name, directory, program, goal, load=None, query=None,
                 files=(), datadir=None, size=0):
        self.name = name
        self.directory = directory
        self.program = program
        self.goal = goal
        self.load = load
        self.query = query
        self.files = files
        self.datadir = datadir
        self.size = size


def label(path):
    return re.sub(r'_xsb|\.P$', '', os.path.basename(path))


def data_cases(cases, test, directory, pattern, programs):
    files = sorted(glob.glob(os.path.join(DATA, test, pattern)),
                   key=os.path.getsize)
    assert files, 'no data for %s/%s' % (test, pattern)
    for prog, query in programs:
        for i, path in enumerate(files):
            cases.append(Case('%s/%s/%s' % (test, prog, label(path)),
                              directory, prog, "test('%s')" % path,
                              "load_dync('%s')" % path, query, size=i))


def all_cases():
    cases = []
    tc = [('tc', 'tc(_,_)'), ('tc_bf', 'tc(1,_)'), ('tc_fb', 'tc(_,1)')]
    sg = [('sg', 'sg(_,_)'), ('sg_bf', 'sg(1,_)'), ('sg_fb', 'sg(_,1)')]
    # The cyclic and acyclic variant of a data set have the same size
    for kind in 'cyc', 'nocyc':
        data_cases(cases, 'recursion', 'recursion/xsb',
                   'tc_*_xsb_%s.P' % kind, tc)
        data_cases(cases, 'recursion', 'recursion/xsb',
                   'sg_*_xsb_%s.P' % kind, sg)
    cases.append(Case('recursion/wine', 'recursion/xsb', 'wine', 'test',
                      'load_dync(wine_data)', 'californiawine(_)',
                      [('recursion/wine.data', 'wine_data.P')]))

    joins = []
    for shape, (x, y) in (('', '__'), ('_bf', '1_'), ('_fb', '_1'),
                          ('_duplicate', '__')):
        for rel in 'a', 'b1', 'b2':
            joins.append(('join%s_%s' % (shape, rel),
                          '%s(%s,%s)' % (rel, x, y)))
    data_cases(cases, 'large-joins', 'large-joins/xsb/join1',
               'd1000_*_xsb_cyc.P', joins)
    cases.append(Case('large-joins/join2', 'large-joins/xsb/join2', 'join2',
                      'test', 'true', 'q(_)'))
    cases.append(Case('large-joins/dblp', 'large-joins/xsb/dblp_test',
                      'dblp_test', 'test', "load_dync('dblp_data.P')",
                      'queryrule(_,_,_,_,_)',
                      [('large-joins/dblp.data', 'dblp_data.P')]))
    cases.append(Case('large-joins/mondial', 'large-joins/xsb/mondial_test',
                      'mondial_test', 'test', "load_dync('mondial_data.P')",
                      'queryrule(_,_,_)',
                      [('large-joins/mondial.data', 'mondial_data.P')]))

    data_cases(cases, 'stratified-negation', 'stratified-negation/xsb',
               'sg_*_xsb.P', [('sg', 'sg2(_,_)')])
    data_cases(cases, 'stratified-negation', 'stratified-negation/xsb',
               'win_*_xsb.P', [('win', 'win(_)')])
    data_cases(cases, 'nonstratified-negation', 'nonstratified-negation/xsb',
               'win_*_xsb.P', [('win', 'win(_)')])
    data_cases(cases, 'nonstratified-negation', 'nonstratified-negation/xsb',
               'ms_*_xsb.P', [('magicset', 'fb(_)')])

    for prog, arg, sizes, query in (
            ('queens', 'queens', (8, 10, 12, 14), 'go(%d,_)'),
            ('puzzle16', 'steps', (14, 16, 18, 20, 22), None),
            ('bitrev', 'length', (16, 17, 18, 19, 20), 'outlist(_,_)')):
        for i, n in enumerate(sizes):
            q = query % n if query and '%' in query else query
            load = 'bitrev(%d)' % n if prog == 'bitrev' else 'true'
            cases.append(Case('compound-terms/%s/%s%d' % (prog, arg, n),
                              'compound-terms/xsb', prog, 'done(%d)' % n,
                              load, q, size=i))

    data_cases(cases, 'indexing', 'indexing/xsb', 'upper*_xsb.P',
               [('test', None)])

    wn = {'hyp': ('Hypernym', 'Hyponym', 'wn_hyp'),
          'mm': ('Meronym', 'Holonym', 'wn_mm')}
    queries = [('testSameSynset', 'sameSynsets(_,_)', []),
               ('testAllGlosses', 'gloss(_,_)', ['wn_g'])]
    for a, b, db in wn.values():
        for x in a, b:
            queries.append(('testAllDirect%ss' % x, 'direct%s(_,_)' % x, [db]))
            queries.append(('testAll%ss' % x,
                            '%s(_,_)' % (x[0].lower() + x[1:]), [db]))
    queries += [
        ('testAllDirectTroponyms', 'directTroponym(_,_)', ['wn_ent']),
        ('testAllTroponyms', 'troponym(_,_)', ['wn_ent']),
        ('testAllDirectAdjectiveClusters', 'directAdjectiveClusters(_,_)',
         ['wn_sim']),
        ('testAllAdjectiveClusters', 'adjectiveClusters(_,_)', ['wn_sim']),
        ('testAllAntonyms', 'antonym(_,_)', ['wn_ant'])]
    for goal, query, dbs in queries:
        load = ','.join("load_dync('../data/%s.pl')" % f
                        for f in ['wn_s'] + dbs)
        cases.append(Case('wordnet/' + goal[4:], 'wordnet/xsb', 'interfaceWN',
                          goal, load, query, datadir='wordnet'))

    univs = os.path.join(DATA, 'lubm', 'univs.P')
    for q, args in ('query1', '_'), ('query2', '_,_,_'), ('query9', '_,_,_'):
        cases.append(Case('lubm/' + q, 'lubm/xsb', 'time_test',
                          "[lubmProgram],orb_time(load_dync('%s'),%s)"
                          % (univs, q),
                          "[lubmProgram],load_dync('%s')" % univs,
                          '%s_1(%s)' % (q, args)))
    return cases


# --------------------------------------------------------------------------
# Running
# --------------------------------------------------------------------------

# Added to the end of the copy of the program both engines run.  It is not
# used by the programs' own timing.
SUPPORT = r"""

orb_time(Load, Query) :-
	cputime(T0), walltime(W0), call(Load),
	cputime(T1), walltime(W1), call(Query),
	cputime(T2), walltime(W2),
	LT is T1-T0, LW is W1-W0, CT is T2-T1, CW is W2-W1,
	open('orb_result.txt', append, Out),
	write(Out, 'loading cputime: '), write(Out, LT), nl(Out),
	write(Out, 'loading walltime: '), write(Out, LW), nl(Out),
	write(Out, 'computing cputime: '), write(Out, CT), nl(Out),
	write(Out, 'computing walltime: '), write(Out, CW), nl(Out),
	close(Out).

orb_answers(Load, Query) :-
	call(Load),
	open('orb_answers.txt', write, Out),
	orb_write_answers(Query, Out),
	close(Out).

orb_write_answers(Query, Out) :-
	call(Query), write(Out, Query), nl(Out), fail.
orb_write_answers(_, _).

orb_done :-
	open('orb_done.txt', write, Out), write(Out, done), nl(Out), close(Out).
"""


def variant(text):
    """Replace subsumptive tabling by variant tabling."""
    return re.sub(r'\)?\s+as\s+subsumptive\s*\.',
                  lambda m: ').' if m.group(0).startswith(')') else '.', text)


def engine_command(opts, engine, program, goal, index=None):
    """Index is None or a tuple (action, file) for index.pl"""
    goal = '%s,orb_done' % goal
    if engine == 'xsb':
        return [opts.xsb, '--nobanner', '--quietload', '--noprompt',
                '-e', "['%s'],%s,halt." % (program, goal)]
    gb = '%dg' % opts.memory
    prepare = []
    if index:
        prepare = ['-g', "use_module('%s')" % os.path.join(HERE, 'index.pl')]
        if index[0] == 'warm':
            prepare += ['-g', "orb_warm_indexes('%s')" % index[1]]
        else:
            goal += ",orb_save_indexes('%s')" % index[1]
    return [opts.swipl, '-f', 'none', '-O', '--stack_limit=' + gb,
            '--table_space=' + gb, '--shared_table_space=' + gb,
            '-g', 'set_prolog_flag(encoding,iso_latin_1)',
            '-g', 'use_module(library(dialect/xsb/source))'] + prepare + [
            '-g', "['%s'],%s" % (program, goal), '-t', 'halt']


def sandbox(opts, case, engine, tag):
    """Create a private copy of the program directory."""
    top = os.path.join(opts.rundir, re.sub(r'[^\w.-]', '_', case.name),
                       '%s-%s' % (engine, tag))
    shutil.rmtree(top, ignore_errors=True)
    cwd = os.path.join(top, 'prog')
    os.makedirs(cwd)
    for path in glob.glob(os.path.join(ROOT, case.directory, '*.P')):
        with open(path, encoding='latin-1', newline='') as fd:
            text = fd.read()
        if opts.tabling == 'variant':
            text = variant(text)
        if os.path.basename(path) == case.program + '.P':
            text += SUPPORT
        with open(os.path.join(cwd, os.path.basename(path)), 'w',
                  encoding='latin-1', newline='') as fd:
            fd.write(text)
    for src, name in case.files:
        dst = os.path.join(cwd, name)
        if os.path.lexists(dst):
            os.unlink(dst)
        os.symlink(os.path.join(DATA, src), dst)
    if case.datadir:
        os.symlink(os.path.join(DATA, case.datadir),
                   os.path.join(top, 'data'))
    return cwd


def number(value):
    return None if value is None else round(float(value), 6)


def parse_times(text):
    """Get times from the output format shared by all programs."""
    res = {}
    for what, key in ('loading', 'load'), ('computing', 'query'):
        for kind, name in (('cpu', r'cputime'), ('wall', r'wall\w+')):
            m = re.findall(r'%s %s:\s*([-\d.eE+]+)' % (what, name), text)
            res['%s_%s' % (key, kind)] = number(m[-1]) if m else None
        if res[key + '_cpu'] is None:        # wordnet
            m = re.findall(r'%s time:\s*([-\d.eE+]+)' % what, text)
            res[key + '_cpu'] = number(m[-1]) if m else None
    if res['query_cpu'] is None:             # indexing
        ops = [re.findall(r'%s %s:\s*([-\d.eE+]+)' % (op, kind), text)
               for kind in ('cputime', 'walltime')
               for op in ('inserting', 'selecting', 'deleting')]
        if all(ops):
            times = [float(m[-1]) for m in ops]
            res['query_cpu'] = round(sum(times[:3]), 6)
            res['query_wall'] = round(sum(times[3:]), 6)
            res['parts'] = dict(zip(('insert', 'select', 'delete'),
                                    times[:3]))
    return res


LIBC = ctypes.CDLL(None)
PR_SET_PDEATHSIG = 1


def execute(opts, cmd, cwd, cpu, timeout):
    def limits():
        os.setsid()
        # Do not leave engines running if we are killed
        LIBC.prctl(PR_SET_PDEATHSIG, signal.SIGKILL)
        if cpu is not None:
            os.sched_setaffinity(0, {cpu})
        size = opts.memory << 30
        # Some headroom above the engine's own limits.  Java needs over 1 GB
        resource.setrlimit(resource.RLIMIT_AS,
                           (size + max(size // 4, 3 << 30),) * 2)
        soft, hard = resource.getrlimit(resource.RLIMIT_STACK)
        want = 1 << 30
        if hard != resource.RLIM_INFINITY:
            want = min(want, hard)
        resource.setrlimit(resource.RLIMIT_STACK, (want, hard))

    env = dict(os.environ, LC_ALL='C.UTF-8')
    with open(os.path.join(cwd, 'orb_output.txt'), 'wb') as out:
        t0 = time.monotonic()
        proc = subprocess.Popen(cmd, cwd=cwd, env=env, stdout=out,
                                stderr=subprocess.STDOUT,
                                stdin=subprocess.DEVNULL, preexec_fn=limits)
        expired = []

        def kill():
            expired.append(True)
            try:
                os.killpg(proc.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass                    # it just finished

        timer = threading.Timer(timeout, kill)
        timer.start()
        _, status, usage = os.wait4(proc.pid, 0)
        timer.cancel()
        proc.returncode = os.waitstatus_to_exitcode(status)
    done = os.path.exists(os.path.join(cwd, 'orb_done.txt'))
    return {
        'status': 'ok' if done else 'timeout' if expired else 'error',
        'process_wall': round(time.monotonic() - t0, 3),
        'process_cpu': round(usage.ru_utime + usage.ru_stime, 3),
        'rss_mb': round(usage.ru_maxrss / 1024, 1),
    }


def read(path):
    try:
        with open(path, encoding='latin-1') as fd:
            return fd.read()
    except FileNotFoundError:
        return ''


def timed_run(opts, case, engine, n, cpu, index=None):
    cwd = sandbox(opts, case, engine, 'time')
    cmd = engine_command(opts, engine, case.program, case.goal, index)
    res = execute(opts, cmd, cwd, cpu, opts.timeout)
    text = ''.join(read(f) for f in
                   sorted(glob.glob(os.path.join(cwd, '*result*.txt'))))
    res.update(parse_times(text or read(os.path.join(cwd, 'orb_output.txt'))))
    if index and index[0] == 'warm':
        res['index_cpu'] = number(read(os.path.join(cwd, 'orb_index.txt'))
                                  .strip() or None)
    if res['query_cpu'] is not None:
        res['total_cpu'] = round((res['load_cpu'] or 0) + res['query_cpu'], 6)
    elif res['status'] == 'ok':
        res['status'] = 'error'
    if res['status'] == 'error':
        res['log'] = cwd
    elif not opts.keep:
        shutil.rmtree(os.path.dirname(cwd), ignore_errors=True)
    return res


DIGEST = r"""
set -eo pipefail
export LC_ALL=C
sorted() { sort -u -S 512M -T . "$@"; }
wc -l < orb_answers.txt
sorted orb_answers.txt | wc -l
if iconv -f UTF-8 -t UTF-8 orb_answers.txt > /dev/null 2>&1
then from=UTF-8; else from=ISO-8859-1; fi
iconv -f $from -t UTF-8 orb_answers.txt | tr -d " \t\r\f\v'" | sorted |
    tr -d '\n' | md5sum
"""


def digest(cwd):
    """Number of answers, distinct answers and a digest of the answer set.

    The digest ignores differences in how the engines write the same answer:
    quotes, white space and the encoding (XSB writes UTF-8 and SWI-Prolog, as
    we run it, ISO Latin 1).  Uses sort(1), as there can be gigabytes of
    answers, too many to hold in our memory for several checks at a time.
    """
    out = subprocess.run(['bash', '-c', DIGEST], cwd=cwd, check=True,
                         stdout=subprocess.PIPE, text=True).stdout.split()
    return {'answers': int(out[0]), 'distinct': int(out[1]), 'digest': out[2]}


def check_run(opts, case, engine):
    """Count and digest the answers. Not timed."""
    cwd = sandbox(opts, case, engine, 'check')
    goal = 'orb_answers((%s),%s)' % (case.load, case.query)
    res = execute(opts, engine_command(opts, engine, case.program, goal),
                  cwd, None, opts.check_timeout)
    if res['status'] == 'ok':
        res.update(digest(cwd))
        shutil.rmtree(os.path.dirname(cwd), ignore_errors=True)
    elif res['status'] == 'timeout' and not opts.keep:
        shutil.rmtree(os.path.dirname(cwd), ignore_errors=True)
    return res


def physical_cpus():
    """One logical CPU for each physical core."""
    seen, cpus = set(), []
    for cpu in sorted(os.sched_getaffinity(0)):
        path = '/sys/devices/system/cpu/cpu%d/topology/thread_siblings_list'
        try:
            core = open(path % cpu).read()
        except OSError:
            core = cpu
        if core not in seen:
            seen.add(core)
            cpus.append(cpu)
    return cpus


def claim_cpus(count):
    """Claim cores, such that concurrent invocations do not share them.

    Sharing a core also means sharing its cache, which was seen to make CPU
    times three times as long.  The lock is released when we exit.
    """
    cores = physical_cpus()
    claimed = []
    # Stay away from the first core, which handles most interrupts
    for cpu in cores[1:] + cores[:1]:
        lock = open(os.path.join(WORK, 'cpu%d.lock' % cpu), 'w')
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            lock.close()
            continue
        claimed.append((cpu, lock))
        if len(claimed) == count:
            return claimed
    sys.exit('there are not enough free cores for --jobs %d' % count)


def time_case(opts, case, cpus, repeat, engines=ENGINES):
    """Run all repeats of one case on one core, alternating the engines."""
    cpu = cpus.get()
    runs = {e: [] for e in engines}
    index = {}
    try:
        if opts.warm and 'swi' in engines:
            os.makedirs(opts.rundir, exist_ok=True)
            path = os.path.join(opts.rundir, re.sub(r'[^\w.-]', '_', case.name)
                                + '.indexes')
            res = timed_run(opts, case, 'swi', 0, cpu, ('save', path))
            if res['status'] == 'ok':
                index['swi'] = ('warm', path)
            else:
                runs['swi'].append(res)     # do not repeat failures
        for n in range(repeat):
            for engine in engines if n % 2 == 0 else reversed(engines):
                if runs[engine] and runs[engine][-1]['status'] != 'ok':
                    continue            # do not repeat failures
                runs[engine].append(timed_run(opts, case, engine, n, cpu,
                                              index.get(engine)))
    finally:
        cpus.put(cpu)
    return {e: summarise(r) for e, r in runs.items()}


def summarise(runs):
    ok = [r for r in runs if r['status'] == 'ok']
    if len(ok) < len(runs):
        return dict(runs[-1], runs=len(runs))
    res = {'status': 'ok', 'runs': len(ok)}
    for key in ('load_cpu', 'load_wall', 'index_cpu', 'query_cpu', 'query_wall', 'total_cpu',
                'process_cpu', 'process_wall', 'rss_mb'):
        values = [r[key] for r in ok if r.get(key) is not None]
        res[key] = statistics.median(values) if values else None
    times = [r['total_cpu'] for r in ok]
    res['spread'] = round(max(times) - min(times), 6)
    if ok[0].get('parts'):
        res['parts'] = {k: statistics.median(r['parts'][k] for r in ok)
                        for k in ok[0]['parts']}
    return res


# --------------------------------------------------------------------------
# Reporting
# --------------------------------------------------------------------------

def agreement(check):
    if not check:
        return '-'
    bad = ['%s %s' % (e, r['status']) for e, r in check.items()
           if r['status'] != 'ok']
    if bad:
        return 'unchecked (%s)' % ', '.join(bad)
    x, s = check['xsb'], check['swi']
    if x['answers'] == s['answers'] and x['digest'] == s['digest']:
        return 'same (%d)' % x['answers']
    if x['distinct'] == s['distinct'] and x['digest'] == s['digest']:
        return 'same set (%d/%d)' % (x['answers'], s['answers'])
    return '**DIFFER** (%d/%d)' % (x['answers'], s['answers'])


def seconds(value):
    return '-' if value is None else '%.3f' % value


def ratio(xsb, swi, key, floor):
    a, b = xsb.get(key), swi.get(key)
    if xsb['status'] != 'ok' or swi['status'] != 'ok' or None in (a, b):
        return None
    if a < floor or b < floor:
        return None                     # below the clock's useful resolution
    return b / a


def geomean(values):
    return statistics.geometric_mean(values) if values else None


def report(opts, info, results):
    lines = ['# XSB versus SWI-Prolog on OpenRuleBench', '']
    lines += ['- %s: %s' % kv for kv in info.items()]
    lines += ['', 'Times are CPU seconds (median). SWI/XSB is a ratio of '
              'times: below 1, SWI-Prolog is faster. The total is load + '
              'query. ' +
              ('XSB creates indexes while loading. SWI-Prolog normally does '
               'so when a query first needs them. Here, it creates the '
               'indexes the query needs at the end of loading: "index SWI" is '
               'the part of "load SWI" this takes. ' if opts.warm else
               'It is the fairest number, as XSB creates indexes while '
               'loading and SWI-Prolog when they are first used by a query. ')
              + 'No ratio is given if a time is below %g s.' % opts.floor, '']
    groups = {}
    for name, res in results.items():
        groups.setdefault(name.split('/')[0], []).append((name, res))
    summary = ['## Summary', '',
               '| test | cases | compared | SWI/XSB total | SWI/XSB query '
               '| not completed XSB | not completed SWI | answers differ |',
               '|---|--:|--:|--:|--:|--:|--:|--:|']
    body = []
    every = []
    for test, rows in groups.items():
        body += ['', '## ' + test, '',
                 '| case | load XSB | load SWI | index SWI | query XSB | query SWI '
                 '| SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |',
                 '|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|']
        query, total = [], []
        for name, res in rows:
            x, s = res['xsb'], res['swi']
            r = ratio(x, s, 'query_cpu', opts.floor)
            t = ratio(x, s, 'total_cpu', opts.floor)
            query += [r] if r else []
            total += [t] if t else []
            cells = [name[len(test) + 1:], seconds(x.get('load_cpu')),
                     seconds(s.get('load_cpu')),
                     seconds(s.get('index_cpu'))]
            cells += [seconds(e['query_cpu']) if e['status'] == 'ok'
                      else e['status'] for e in (x, s)]
            cells += ['%.2f' % t if t else '-', '%.2f' % r if r else '-',
                      '%.0f' % x['rss_mb'],
                      '%.0f' % s['rss_mb'], agreement(res.get('check'))]
            body.append('| ' + ' | '.join(cells) + ' |')
        every += total
        summary.append('| %s | %d | %d | %s | %s | %d | %d | %d |' % (
            test, len(rows), len(total),
            '%.2f' % geomean(total) if total else '-',
            '%.2f' % geomean(query) if query else '-',
            sum(r['xsb']['status'] != 'ok' for _, r in rows),
            sum(r['swi']['status'] != 'ok' for _, r in rows),
            sum('DIFFER' in agreement(r.get('check')) for _, r in rows)))
    if every:
        summary += ['', 'Geometric mean of the SWI/XSB total ratio over the '
                    '%d compared cases: **%.2f**. Cases that did not complete '
                    'on both engines are not in the means.'
                    % (len(every), geomean(every))]
    return '\n'.join(lines + summary + body) + '\n'


def add_reuse_options(parser):
    parser.add_argument('--reuse', metavar='JSON',
                        help='get the results that are not selected by --run '
                             'from this file')
    parser.add_argument('--run', action='append', metavar='ENGINE[:REGEX]',
                        help='with --reuse: only run this engine, on the cases '
                             'that match REGEX (default all).  Can be repeated')


class Reuse:
    """Old results for the engines and cases that are not selected by --run"""

    def __init__(self, opts, parser, engines):
        if bool(opts.reuse) != bool(opts.run):
            parser.error('--reuse and --run must be used together')
        self.old = None
        if not opts.reuse:
            return
        with open(opts.reuse) as fd:
            self.old = json.load(fd)
        self.selected = {}
        for spec in opts.run:
            engine, _, pattern = spec.partition(':')
            if engine not in engines:
                parser.error('--run: unknown engine: ' + engine)
            self.selected.setdefault(engine, []).append(pattern)

    def must_run(self, engine, case):
        """True if we must run the engine, i.e., there is no old result"""
        return (self.old is None or
                any(re.search(p, case.name)
                    for p in self.selected.get(engine, ())) or
                engine not in self.old['results'].get(case.name, {}))

    def result(self, engine, case):
        return self.old['results'][case.name][engine]

    def check(self, engine, case):
        """Old check or None.  Old answers cannot be used for a new run"""
        if self.must_run(engine, case):
            return None
        return self.old['results'][case.name].get('check', {}).get(engine)

    def verify(self, info, engines, cases):
        """Stop if the old results were made in another way.  Engines is a dict
        from the name of the engine to its key in info."""
        if self.old is None:
            return
        reused = {e: sum(not self.must_run(e, c) for c in cases)
                  for e in engines}
        keys = [k for e, k in engines.items() if reused[e]]
        keys += ['CPU', 'Tabling', 'Runs', 'Limits', 'Data seed']
        for key in keys:
            if key in info and key in self.old['info'] and \
               info[key] != self.old['info'][key]:
                sys.exit('--reuse: %s is "%s", but it was "%s"' %
                         (key, info[key], self.old['info'][key]))
        info['Results from an earlier run'] = ', '.join(
            '%s %d of %d' % (engines[e], n, len(cases))
            for e, n in reused.items() if n)


def version(cmd):
    # XSB prints its version to stderr
    out = subprocess.run(cmd, stdin=subprocess.DEVNULL, text=True,
                         stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT).stdout
    return ' '.join(out.split('\n')[:2]).strip()


def main():
    xsb = os.path.expanduser('~/3rdparty/xsb-code/XSB/bin/xsb')
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('tests', nargs='*',
                        help='regular expressions on the case name, e.g. '
                             'recursion/tc (default: all)')
    parser.add_argument('--xsb', default=os.environ.get(
        'XSB', xsb if os.path.exists(xsb) else 'xsb'))
    parser.add_argument('--swipl', default=os.environ.get('SWIPL', 'swipl'))
    parser.add_argument('--sizes', type=int, default=99, metavar='N',
                        help='only use the N smallest data sets per program')
    parser.add_argument('--repeat', type=int, default=3)
    parser.add_argument('--timeout', type=float, default=300)
    parser.add_argument('--check-timeout', type=float, default=300)
    parser.add_argument('--memory', type=int, default=16, metavar='GB')
    parser.add_argument('--jobs', type=int, default=1,
                        help='cases to time in parallel, each on its own '
                             'physical core (default 1: most reliable)')
    parser.add_argument('--screen', type=int, default=0, metavar='N',
                        help='first run all cases once, N in parallel, and '
                             'only time those that complete')
    parser.add_argument('--check-jobs', type=int, default=4)
    parser.add_argument('--no-check', dest='check', action='store_false',
                        help='do not compare the answers')
    parser.add_argument('--tabling', choices=('declared', 'variant'),
                        default='declared',
                        help='variant: replace all subsumptive tables')
    parser.add_argument('--no-warm', dest='warm', action='store_false',
                        help='let SWI-Prolog create indexes in the query '
                             'instead of at the end of loading')
    parser.add_argument('--floor', type=float, default=0.02)
    parser.add_argument('--seed', type=int, default=1)
    parser.add_argument('--output', default=os.path.join(HERE, 'results'),
                        help='write OUTPUT.md and OUTPUT.json')
    parser.add_argument('--resume', action='store_true',
                        help='continue an interrupted run from '
                             'OUTPUT.partial.json')
    add_reuse_options(parser)
    parser.add_argument('--keep', action='store_true',
                        help='keep the run directories')
    parser.add_argument('--list', action='store_true')
    opts = parser.parse_args()
    opts.rundir = os.path.join(WORK, 'run', os.path.basename(opts.output))

    make_data(opts.seed)
    cases = [c for c in all_cases() if c.size < opts.sizes and
             (not opts.tests or any(re.search(t, c.name)
                                    for t in opts.tests))]
    cases.sort(key=lambda c: c.size)
    if opts.list:
        print('\n'.join(c.name for c in cases))
        return
    if not cases:
        parser.error('no benchmark matches')

    reuse = Reuse(opts, parser, ENGINES)
    torun = {c.name: tuple(e for e in ENGINES if reuse.must_run(e, c))
             for c in cases}
    results = {c.name: {e: reuse.result(e, c) for e in ENGINES
                        if e not in torun[c.name]} for c in cases}
    settings = {k: getattr(opts, k) for k in (
        'xsb', 'swipl', 'timeout', 'check_timeout', 'memory', 'repeat',
        'tabling', 'seed', 'warm', 'reuse', 'run')}
    partial = opts.output + '.partial.json'
    finished = {'screen': [], 'time': [], 'check': []}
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

    claimed = claim_cpus(max(opts.jobs, opts.screen))
    load = os.getloadavg()[0]
    if load > 1.5:
        print('Warning: the load is %.1f; timings may be unreliable' % load,
              file=sys.stderr)

    model = re.search(r'model name\s*:\s*(.*)', read('/proc/cpuinfo'))
    info = {
        'XSB': version([opts.xsb, '--version']),
        'SWI-Prolog': version([opts.swipl, '-f', 'none', '-g',
                               "(current_prolog_flag(version_git,V)->true;"
                               "current_prolog_flag(version,V)),"
                               "(current_prolog_flag(cmake_build_type,B)"
                               "->true;B=unknown),"
                               "format('~w, ~w build',[V,B])", '-t', 'halt']),
        'CPU': model.group(1) if model else 'unknown',
        'Tabling': opts.tabling,
        'Runs': '%d per engine, %d case(s) at a time, one core each'
                % (opts.repeat, opts.jobs) +
                (', after screening %d in parallel' % opts.screen
                 if opts.screen else ''),
        'Limits': '%g s, %d GB' % (opts.timeout, opts.memory),
        'Load at start': '%.1f' % load,
        'Data seed': opts.seed,
    }
    reuse.verify(info, {'xsb': 'XSB', 'swi': 'SWI-Prolog'}, cases)

    def time_cases(todo, jobs, repeat, what):
        """Todo is a list of (case, engines)"""
        todo = [(c, e) for c, e in todo if c.name not in finished[what]]
        cpus = queue.Queue()
        for cpu, _lock in claimed[:jobs]:
            cpus.put(cpu)
        with cf.ThreadPoolExecutor(jobs) as pool:
            tasks = {pool.submit(time_case, opts, c, cpus, repeat, e): c
                     for c, e in todo}
            for n, task in enumerate(cf.as_completed(tasks), 1):
                name = tasks[task].name
                results[name].update(task.result())
                save(what, name)
                print('[%s %d/%d] %-60s %s' % (
                    what, n, len(todo), name, ' '.join(
                        '%s %-9s' % (e, seconds(r['total_cpu'])
                                     if r['status'] == 'ok' else r['status'])
                        for e, r in results[name].items()
                        if e in ENGINES)), flush=True)

    todo = [(c, torun[c.name]) for c in cases if torun[c.name]]
    if opts.screen:
        time_cases(todo, opts.screen, 1, 'screen')
        todo = [(c, tuple(e for e in engines
                          if results[c.name][e]['status'] == 'ok'))
                for c, engines in todo]
        todo = [(c, engines) for c, engines in todo if engines]
    time_cases(todo, opts.jobs, opts.repeat, 'time')

    if opts.check:
        # After the timing, so it cannot disturb it. Only check what both
        # engines completed.
        todo = [c for c in cases if c.query and all(
            results[c.name][e]['status'] == 'ok' for e in ENGINES)]
        def check_case(c):
            check = {}
            for e in ENGINES:
                check[e] = reuse.check(e, c) or check_run(opts, c, e)
                if check[e]['status'] != 'ok':
                    break               # nothing to compare with
            return check

        with cf.ThreadPoolExecutor(opts.check_jobs) as pool:
            jobs = {pool.submit(check_case, c): c.name for c in todo
                    if c.name not in finished['check']}
            for n, job in enumerate(cf.as_completed(jobs), 1):
                name = jobs[job]
                results[name]['check'] = job.result()
                save('check', name)
                print('[check %d/%d] %-59s %s' % (
                    n, len(jobs), name, agreement(results[name]['check'])),
                      flush=True)
        for c in todo:
            verdict = agreement(results[c.name]['check'])
            if not verdict.startswith('same'):
                print('answers %s: %s' % (c.name, verdict))

    with open(opts.output + '.json', 'w') as fd:
        json.dump({'info': info, 'results': results}, fd, indent=1)
    text = report(opts, info, results)
    with open(opts.output + '.md', 'w') as fd:
        fd.write(text)
    print('\n' + text[text.index('## Summary'):].split('\n\n## ')[0])
    if os.path.exists(partial):
        os.remove(partial)
    print('\nDetails: %s.md' % opts.output)


if __name__ == '__main__':
    main()
