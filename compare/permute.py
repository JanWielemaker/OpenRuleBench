#!/usr/bin/env python3
"""Compare engines on all reasonable formulations of the same rules.

The normal comparison uses one formulation of each program, which may suit one
engine better than the other.  This script generates all formulations that a
user could reasonably write and reports, for each engine, how many of them it
completes and how the time depends on the formulation.  See README.md.

    permute.py list                 show the formulations
    permute.py prepare              generate and compile all programs
    permute.py time --jobs 8        measure
    permute.py check --jobs 8       check the answers of what completed
    permute.py calibrate            effect of running several jobs at a time
    permute.py report

Results are added to the JSON file after each run, so each command continues
where it was stopped.
"""

import argparse
import contextlib
import itertools
import json
import math
import os
import queue
import random
import re
import shutil
import statistics
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor

import compare as base
import engines

WORK = os.path.join(base.WORK, 'permute')
FLOOR = 0.1             # seconds; faster is mostly the start of the process

# --------------------------------------------------------------------------
# Formulations
# --------------------------------------------------------------------------


def variables(goal):
    return set(re.findall(r'\b[A-Z]\w*', goal))


def orders(goals):
    """Orders of the goals that do not introduce a Cartesian product: each
    goal shares a variable with an earlier one."""
    for perm in itertools.permutations(goals):
        seen = variables(perm[0])
        for goal in perm[1:]:
            if not seen & variables(goal):
                break
            seen |= variables(goal)
        else:
            yield perm


def rule(head, goals):
    return '%s :- %s.' % (head, ', '.join(goals))


def tc_rules():
    """Right, left and double recursion, each in both orders"""
    for name, goals in (('right', ('par(X,Z)', 'tc(Z,Y)')),
                        ('left', ('tc(X,Z)', 'par(Z,Y)')),
                        ('double', ('tc(X,Z)', 'tc(Z,Y)'))):
        for i, perm in enumerate(orders(goals)):
            yield (name + ('-swap' if i else ''),
                   ['tc(X,Y) :- par(X,Y).', rule('tc(X,Y)', perm)])


def sg_rules():
    names = {'par(X,Z)': 'x', 'sg(Z,Z1)': 'sg', 'par(Y,Z1)': 'y'}
    for perm in orders(tuple(names)):
        yield ('-'.join(names[g] for g in perm),
               ['sg(X,X) :- par(X,_).', 'sg(X,X) :- par(_,X).',
                'sg(X,X) :- sib(X,_).', 'sg(X,X) :- sib(_,X).',
                'sg(X,Y) :- sib(X,Y).', rule('sg(X,Y)', perm)])


JOINS = {'a': ('b1', 'b2'), 'b1': ('c1', 'c2'), 'b2': ('c3', 'c4'),
         'c1': ('d1', 'd2')}


def join_rules(top):
    """Both orders for each rule on which `top` depends"""
    def used(pred):
        if pred not in JOINS:
            return []
        return [pred] + [p for q in JOINS[pred] for p in used(q)]

    preds = used(top)
    for swaps in itertools.product((False, True), repeat=len(preds)):
        rules = []
        for pred, swap in zip(preds, swaps):
            p, q = JOINS[pred]
            goals = ('%s(X,Z)' % p, '%s(Z,Y)' % q)
            rules.append(rule('%s(X,Y)' % pred,
                              goals[::-1] if swap else goals))
        yield ''.join('ba' if s else 'ab' for s in swaps), rules


# family: predicate, data (test, pattern), facts, formulations
FAMILIES = {
    'tc': [('tc', tc_rules, ('par',))],
    'sg': [('sg', sg_rules, ('par', 'sib'))],
    'join': [(t, (lambda t=t: join_rules(t)),
              ('c2', 'c3', 'c4', 'd1', 'd2')) for t in ('a', 'b1', 'b2')],
}
DATASETS = {
    'tc': ('recursion', ('tc_*_xsb_cyc.P', 'tc_*_xsb_nocyc.P')),
    'sg': ('recursion', ('sg_*_xsb_cyc.P', 'sg_*_xsb_nocyc.P')),
    'join': ('large-joins', ('d1000_*_xsb_cyc.P',)),
}
QUERIES = (('ff', '_,_'), ('bf', '1,_'), ('fb', '_,1'))


def program_text(pred, facts, rules):
    """Declarations as in the original programs: the predicate of the query
    uses subsumptive tabling, other derived predicates are tabled and the
    facts have an index on both arguments."""
    heads = sorted({r.split('(')[0] for r in rules} - {pred})
    lines = [':- import load_dync/1 from consult.']
    lines += [':- index(%s/2, [1,2]).' % f for f in facts]
    lines += [':- table %s/2 as subsumptive.' % pred]
    lines += [':- table %s/2.' % h for h in heads]
    return '\n'.join(lines + [''] + rules) + '\n'


def all_cases(size):
    """Cases for compare.py, extended with family, benchmark and variant"""
    cases = []
    for family, preds in FAMILIES.items():
        test, patterns = DATASETS[family]
        for pattern in patterns:
            files = sorted(base.glob.glob(os.path.join(base.DATA, test,
                                                       pattern)),
                           key=os.path.getsize)
            if size >= len(files):
                continue
            path = files[size]
            for pred, formulations, facts in preds:
                for (vname, rules), (mode, args) in itertools.product(
                        formulations(), QUERIES):
                    query = '%s(%s)' % (pred, args)
                    directory = os.path.join(WORK, 'programs',
                                             '%s-%s' % (pred, vname))
                    load = "load_dync('%s')" % path
                    case = base.Case(
                        '%s-%s/%s/%s' % (pred, mode, vname, base.label(path)),
                        directory, 'prog',
                        'orb_time(%s,((%s,fail);true))' % (load, query),
                        load, query, size=size)
                    case.family = family
                    case.benchmark = '%s-%s' % (pred, mode)
                    case.variant = vname
                    case.data = base.label(path)
                    case.text = program_text(pred, facts, rules)
                    cases.append(case)
    add_extra(cases, size)
    return cases


def split_goals(body):
    """Goals of a conjunction without nested commas outside arguments"""
    return re.findall(r"[^\s,()]+\([^()]*\)", body)


def wine_text(rnd):
    """The wine program with the goals of each rule in a random order"""
    with open(os.path.join(base.ROOT, 'recursion/xsb/wine.P'),
              encoding='latin-1') as fd:
        text = fd.read()

    def shuffle(m):
        goals = split_goals(m.group(2))
        if len(goals) < 2 or 'cputime' in m.group(2):
            return m.group(0)
        return rule(m.group(1), rnd.choice(list(orders(goals))))

    return re.sub(r'^([a-z]\w*\([^()]*\))\s*:-\s*([a-z][^.]*)\.', shuffle, text,
                  flags=re.M)


WINE_SAMPLE = 20


def dblp_programs():
    names = {"att(X,title,T)": 't', "att(X,year,Y)": 'y',
             "att(X,author,A)": 'a', "att(X,month,M)": 'm'}
    for perm in orders(tuple(names)):
        yield (''.join(names[g] for g in perm),
               ':- import load_dync/1 from consult.\n' +
               rule('queryrule(X,T,Y,A,M)', perm) + '\n')


def mondial_programs():
    query = {"isa(prov(X,'cn'),provi)": 'i', "att(prov(X,'cn'),number,A)": 'n',
             "att(prov(X,'cn'),number2,D)": 'm'}
    p = {'province(Y,X,D,_,_,_)': 'p', 'city(_,X,Y,A,_,_)': 'c'}
    for q, r in itertools.product(orders(tuple(query)), orders(tuple(p))):
        yield (''.join(query[g] for g in q) + '-' + ''.join(p[g] for g in r),
               '\n'.join([
                   ':- import load_dync/1 from consult.',
                   ':- table isa/2, att/3, p/4, queryrule/3.',
                   ':- index(p/4,[1,2,3,4]).',
                   ':- index(province/6,[1,2,3,4,5,6]).',
                   ':- index(city/6,[1,2,3,4,5,6]).',
                   'isa(prov(Y,X),provi) :- p(_,_,X,Y).',
                   'att(prov(Y,X),number,A) :- p(A,_,X,Y).',
                   'att(prov(Y,X),number2,D) :- p(_,D,X,Y).',
                   rule('p(A,D,X,Y)', r), rule('queryrule(X,A,D)', q), '']))


def negation_programs():
    """Stratified same generation: orders of sg and of the recursive rule for
    ancestors.  The negation needs its arguments and must come last."""
    for (sname, sg), (aname, goals) in itertools.product(
            sg_rules(), (('right', 'par(X,Z), ans(Z,Y)'),
                         ('right-swap', 'ans(Z,Y), par(X,Z)'),
                         ('left', 'ans(X,Z), par(Z,Y)'),
                         ('left-swap', 'par(Z,Y), ans(X,Z)'))):
        yield ('%s_%s' % (sname, aname), '\n'.join([
            ':- import load_dync/1 from consult.',
            ':- index(par/2, [1,2]).', ':- index(sib/2, [1,2]).',
            ':- table sg/2 as subsumptive.', ':- table ans/2 as subsumptive.']
            + sg + ['ans(X,Y) :- par(X,Y).', 'ans(X,Y) :- %s.' % goals,
                    'nonsg(X,Y) :- ans(X,Y).', 'nonsg(X,Y) :- ans(Y,X).',
                    'sg2(X,Y) :- sg(X,Y), not(nonsg(X,Y)).', '']))


def wine_programs():
    rnd = random.Random(1)
    for i in range(WINE_SAMPLE):
        yield 'random%02d' % (i + 1), wine_text(rnd)


def extra_cases(size):
    """Programs with their own rules and data"""
    neg = sorted(base.glob.glob(os.path.join(
        base.DATA, 'stratified-negation', 'sg_*_xsb.P')), key=os.path.getsize)
    if size < len(neg):
        yield ('negation', 'sg2(_,_)', "load_dync('%s')" % neg[size], (),
               base.label(neg[size]), negation_programs())
    if size == 0:
        for name, query, test, programs in (
                ('dblp', 'queryrule(_,_,_,_,_)', 'large-joins', dblp_programs),
                ('mondial', 'queryrule(_,_,_)', 'large-joins',
                 mondial_programs),
                ('wine', 'californiawine(_)', 'recursion', wine_programs)):
            yield (name, query, "load_dync('%s_data.P')" % name,
                   [('%s/%s.data' % (test, name), '%s_data.P' % name)],
                   name, programs())


def add_extra(cases, size):
    for name, query, load, files, data, programs in extra_cases(size):
        for vname, text in programs:
            case = base.Case(
                '%s/%s/%s' % (name, vname, data),
                os.path.join(WORK, 'programs', '%s-%s' % (name, vname)),
                'prog', 'orb_time(%s,((%s,fail);true))' % (load, query),
                load, query, files, size=size)
            case.family = case.benchmark = name
            case.variant, case.data, case.text = vname, data, text
            cases.append(case)


def write_programs(cases):
    for case in cases:
        os.makedirs(case.directory, exist_ok=True)
        with open(os.path.join(case.directory, 'prog.P'), 'w') as fd:
            fd.write(case.text)


# --------------------------------------------------------------------------
# Running
# --------------------------------------------------------------------------


class Store:
    """Results: {case: {engine: {prepare, runs: [...], check}}}"""

    def __init__(self, path):
        self.path = path
        self.lock = threading.Lock()
        self.data = {'info': {}, 'cases': {}, 'results': {}}
        if os.path.exists(path):
            with open(path) as fd:
                self.data = json.load(fd)

    def get(self, case, engine):
        return self.data['results'].setdefault(case.name, {}) \
            .setdefault(engine, {})

    def save(self):
        tmp = self.path + '.tmp'
        with open(tmp, 'w') as fd:
            json.dump(self.data, fd, indent=1)
        os.replace(tmp, self.path)


def spread_cpus():
    """Physical cores, taking them in turn from each group that shares a
    level 3 cache."""
    groups = {}
    for cpu in PHYSICAL():
        try:
            with open('/sys/devices/system/cpu/cpu%d/cache/index3/'
                      'shared_cpu_list' % cpu) as fd:
                group = fd.read()
        except OSError:
            group = ''
        groups.setdefault(group, []).append(cpu)
    return [c for cs in itertools.zip_longest(*groups.values())
            for c in cs if c is not None]


PHYSICAL = base.physical_cpus
base.physical_cpus = spread_cpus


FLOWLOG = threading.Lock()


def foreign_dir(opts, case, engine):
    return engines.rundir(opts, case, engine, 'time')


def run_one(opts, case, engine, cpu):
    if engine in engines.NATIVE:
        return base.timed_run(opts, case, engine, 0, cpu)
    # Run in a copy: engines leave files behind that affect the next run
    keep = foreign_dir(opts, case, engine)
    saved = keep + '.orig'
    if not os.path.isdir(saved):
        os.rename(keep, saved)
    shutil.rmtree(keep, ignore_errors=True)
    shutil.copytree(saved, keep, symlinks=True)
    res = engines.execute(opts, case, engine, 'time', cpu, opts.timeout)
    if res['status'] == 'error':
        res['output'] = base.read(os.path.join(keep, 'orb_output.txt'))[-500:]
    shutil.rmtree(keep, ignore_errors=True)
    return res


def pool(opts, jobs, tasks, work, what):
    """Run work(task, cpu), each worker on its own core"""
    claimed = base.claim_cpus(jobs)
    cpus = queue.Queue()
    for cpu, _ in claimed:
        cpus.put(cpu)
    count = itertools.count(1)
    start = time.time()

    def one(task):
        cpu = cpus.get()
        try:
            text = work(task, cpu)
        except Exception as ex:                 # one task must not stop all
            text = 'EXCEPTION %r' % ex
        finally:
            cpus.put(cpu)
        print('[%s %d/%d %ds] %s' % (what, next(count), len(tasks),
                                     time.time() - start, text), flush=True)

    with ThreadPoolExecutor(jobs) as ex:
        list(ex.map(one, tasks))
    for _, lock in claimed:
        lock.close()


def prepare(opts, cases, store):
    tasks = [(c, e) for c in cases for e in opts.engines
             if e not in engines.NATIVE
             and store.get(c, e).get('prepare') not in ('ok', 'unsupported')]

    def work(task, cpu):
        case, engine = task
        shutil.rmtree(foreign_dir(opts, case, engine) + '.orig',
                      ignore_errors=True)
        # FlowLog programs share a directory for compilation
        with FLOWLOG if engine == 'flowlog' else contextlib.nullcontext():
            t0 = time.time()
            status = engines.try_convert(opts, case, engine, 'time')
        with store.lock:
            store.get(case, engine).update(
                prepare=status, prepare_wall=round(time.time() - t0, 2))
            store.save()
        return '%-40s %-10s %s' % (case.name, engine, status)

    pool(opts, opts.jobs, tasks, work, 'prepare')


def runnable(opts, cases, store):
    return [(c, e) for c in cases for e in opts.engines
            if e in engines.NATIVE or store.get(c, e).get('prepare') == 'ok']


def measure(opts, cases, store):
    """All first runs, then all second runs, ...  The order is random, such
    that what else is running does not depend on the engine or program."""
    rnd = random.Random(opts.seed)
    for n in range(opts.repeat):
        tasks = []
        for case, engine in runnable(opts, cases, store):
            runs = store.get(case, engine).get('runs', [])
            if len(runs) <= n and all(r['status'] == 'ok' for r in runs):
                tasks.append((case, engine))
        rnd.shuffle(tasks)

        def work(task, cpu):
            case, engine = task
            res = run_one(opts, case, engine, cpu)
            res['jobs'] = opts.jobs
            with store.lock:
                store.get(case, engine).setdefault('runs', []).append(res)
                store.save()
            return '%-40s %-10s %-8s %.2f' % (case.name, engine,
                                              res['status'],
                                              res['process_cpu'])

        pool(opts, opts.jobs, tasks, work, 'time %d' % (n + 1))


def check(opts, cases, store):
    """Digest of the answers for everything that completed"""
    tasks = [(c, e) for c, e in runnable(opts, cases, store)
             if 'check' not in store.get(c, e)
             and any(r['status'] == 'ok'
                     for r in store.get(c, e).get('runs', []))]

    def work(task, cpu):
        case, engine = task
        if engine in engines.NATIVE:
            res = base.check_run(opts, case, engine)
        else:
            with (FLOWLOG if engine == 'flowlog' else
                  contextlib.nullcontext()):
                status = engines.try_convert(opts, case, engine, 'check')
            if status != 'ok':
                res = {'status': status}
            else:
                res = engines.execute(opts, case, engine, 'check', None,
                                      opts.check_timeout)
                cwd = engines.rundir(opts, case, engine, 'check')
                if res['status'] == 'ok':
                    res.update(base.digest(cwd))
                shutil.rmtree(cwd, ignore_errors=True)
        with store.lock:
            store.get(case, engine)['check'] = res
            store.save()
        return '%-40s %-10s %-8s %s' % (case.name, engine, res['status'],
                                        res.get('distinct'))

    pool(opts, opts.jobs, tasks, work, 'check')


def calibrate(opts, cases, store):
    """Run a sample with 1, 4, ... jobs.  Everything in the sample is started
    in random order, and while the last ones run others keep the machine
    equally busy, so the load is constant."""
    rnd = random.Random(opts.seed)
    sample = {}
    for case, engine in runnable(opts, cases, store):
        runs = store.get(case, engine).get('runs', [])
        if runs and runs[0]['status'] == 'ok' and \
                0.5 <= runs[0]['process_cpu'] <= 15:
            sample.setdefault(engine, []).append((case, engine))
    tasks = [t for ts in sample.values()
             for t in rnd.sample(ts, min(opts.sample, len(ts)))]
    out = store.data.setdefault('calibration', {})
    for jobs in opts.levels:
        done = out.setdefault(str(jobs), {})
        todo = [t for t in tasks for _ in range(
            opts.repeat - len(done.get('%s %s' % (t[1], t[0].name), [])))]
        rnd.shuffle(todo)
        busy = {}

        def work(task, cpu):
            case, engine = task
            key = '%s %s' % (engine, case.name)
            with store.lock:
                lock = busy.setdefault(key, threading.Lock())
            with lock:                          # they share a directory
                res = run_one(opts, case, engine, cpu)
            with store.lock:
                done.setdefault(key, []).append(
                    res['process_cpu'] if res['status'] == 'ok' else None)
                store.save()
            return '%-50s %-8s %.2f' % (key, res['status'],
                                        res['process_cpu'])

        pool(opts, jobs, todo, work, 'jobs=%d' % jobs)


# --------------------------------------------------------------------------
# Report
# --------------------------------------------------------------------------


def outcome(entry, reference):
    """(status, time): ok, timeout, error, wrong or unsupported"""
    if entry.get('prepare', 'ok') != 'ok':
        return ('unsupported' if entry['prepare'] == 'unsupported'
                else 'error'), None
    runs = entry.get('runs')
    if not runs:
        return None, None
    bad = [r['status'] for r in runs if r['status'] != 'ok']
    if bad:
        return bad[0], None
    digest = entry.get('check', {}).get('digest')
    if digest and reference and digest != reference:
        return 'wrong', None
    return 'ok', statistics.median(r['process_cpu'] for r in runs)


def references(cases, store):
    """Most common digest for each query and data set"""
    votes = {}
    for c in cases:
        for entry in store.data['results'].get(c.name, {}).values():
            d = entry.get('check', {}).get('digest')
            if d:
                votes.setdefault((c.benchmark, c.data), []).append(d)
    return {k: statistics.mode(v) for k, v in votes.items()}


def weights(cases):
    """Families count equally, in there the benchmarks and in there the
    formulations and data sets."""
    count = {}
    for c in cases:
        count.setdefault(c.family, {}).setdefault(c.benchmark, []).append(c)
    return {c.name: 1 / (len(count) * len(count[c.family]) *
                         len(count[c.family][c.benchmark])) for c in cases}


def wmean_log(pairs):
    total = sum(w for w, _ in pairs)
    return math.exp(sum(w * math.log(max(v, FLOOR)) for w, v in pairs) / total)


PROFILE = (1, 1.5, 2, 5, 10, 20, 50, 100, 1000)


def report(opts, cases, store):
    refs = references(cases, store)
    names = [e for e in opts.engines
             if any(store.data['results'].get(c.name, {}).get(e, {})
                    for c in cases)]
    table = {}
    for c in cases:
        for e in names:
            entry = store.data['results'].get(c.name, {}).get(e, {})
            table[c.name, e] = outcome(entry, refs.get((c.benchmark, c.data)))
    w = weights(cases)
    best = {c.name: min([max(table[c.name, e][1], FLOOR) for e in names
                         if table[c.name, e][1] is not None], default=None)
            for c in cases}
    out = ['# All formulations of the same rules', '',
           '%d formulations, limits: %g seconds and %d GB, %d jobs at a time.'
           % (len(cases), opts.timeout, opts.memory, opts.jobs), '',
           'Time is the CPU time of the process. Mean is the weighted '
           'geometric mean, where a failure counts as 10 (or 2) times the '
           'limit.', '',
           '| engine | completed | timeout | error | wrong | n/a | '
           'mean (x10) | mean (x2) |',
           '|---|---:|---:|---:|---:|---:|---:|---:|']
    rows = []
    for e in names:
        valid = [c for c in cases
                 if table[c.name, e][0] not in (None, 'unsupported')]
        if not valid:
            continue
        count = {s: sum(table[c.name, e][0] == s for c in cases)
                 for s in ('timeout', 'error', 'wrong', 'unsupported')}
        ok = sum(w[c.name] for c in valid if table[c.name, e][0] == 'ok') \
            / sum(w[c.name] for c in valid)

        def mean(factor):
            return wmean_log([(w[c.name], table[c.name, e][1]
                               if table[c.name, e][0] == 'ok'
                               else factor * opts.timeout) for c in valid])
        rows.append((mean(10), '| %s | %.0f%% | %d | %d | %d | %d | %.2f | '
                     '%.2f |' % (e, 100 * ok, count['timeout'],
                                 count['error'], count['wrong'],
                                 count['unsupported'], mean(10), mean(2))))
    out += [r for _, r in sorted(rows)]
    out += ['', '## Performance profile', '',
            'Percentage (weighted) solved within a factor of the fastest '
            'engine for the same formulation. Times below %g s count as '
            'that.' % FLOOR, '',
            '| engine | ' + ' | '.join('%gx' % f for f in PROFILE) + ' |',
            '|---|' + '---:|' * len(PROFILE)]
    for e in names:
        valid = [c for c in cases if best[c.name] is not None
                 and table[c.name, e][0] not in (None, 'unsupported')]
        if not valid:
            continue
        total = sum(w[c.name] for c in valid)
        out.append('| %s | %s |' % (e, ' | '.join(
            '%.0f' % (100 * sum(w[c.name] for c in valid
                                if table[c.name, e][0] == 'ok' and
                                max(table[c.name, e][1], FLOOR) <=
                                f * best[c.name] * 1.0001) / total)
            for f in PROFILE)))
    out += ['', '## Effect of the formulation', '',
            'Best / median / worst time in seconds, `-` is a failure. The '
            'last line is the best formulation.', '']
    groups = {}
    for c in cases:
        groups.setdefault((c.benchmark, c.data), []).append(c)
    for (bench, data), cs in groups.items():
        out += ['### %s, %s (%d formulations)' % (bench, data, len(cs)), '',
                '| | ' + ' | '.join(names) + ' |',
                '|---|' + '---:|' * len(names)]
        cols = {}
        for e in names:
            cols[e] = sorted((table[c.name, e][1]
                              if table[c.name, e][0] == 'ok' else math.inf,
                              c.variant) for c in cs
                             if table[c.name, e][0] not in (None,
                                                            'unsupported'))
        for name, pick in (('best', lambda v: v[0]),
                           ('median', lambda v: v[len(v) // 2]),
                           ('worst', lambda v: v[-1])):
            out.append('| %s | %s |' % (name, ' | '.join(
                'n/a' if not v else '-' if pick(v)[0] == math.inf
                else '%.2f' % pick(v)[0] for v in cols.values())))
        out += ['| | %s |' % ' | '.join(
            v[0][1] if v and v[0][0] < math.inf else ''
            for v in cols.values()), '']
    if store.data.get('calibration'):
        out += calibration_report(store.data['calibration'], names)
    text = '\n'.join(out) + '\n'
    with open(opts.output + '.md', 'w') as fd:
        fd.write(text)
    print(text)


def calibration_report(cal, names):
    """Slowdown and spread for several jobs at a time"""
    levels = sorted(cal, key=int)
    ref = cal[levels[0]]
    out = ['## Effect of running several jobs at a time', '',
           'Median time relative to one job at a time (geometric mean over '
           'the sample) and, between brackets, the median spread '
           '(max/min - 1) of the repeats.', '',
           '| engine | ' + ' | '.join('%s jobs' % n for n in levels) + ' |',
           '|---|' + '---:|' * len(levels)]
    for e in names:
        cells = []
        for level in levels:
            rel, spread = [], []
            for key, runs in cal[level].items():
                base_runs = ref.get(key, [])
                if key.split()[0] != e or None in runs or not base_runs \
                        or None in base_runs:
                    continue
                rel.append(statistics.median(runs) /
                           statistics.median(base_runs))
                spread.append(max(runs) / min(runs) - 1)
            cells.append('%.2f (%.0f%%)' % (
                statistics.geometric_mean(rel),
                100 * statistics.median(spread)) if rel else '')
        out.append('| %s | %s |' % (e, ' | '.join(cells)))
    return out + ['']


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.
                                     RawDescriptionHelpFormatter)
    parser.add_argument('command', choices=('list', 'prepare', 'time',
                                            'check', 'calibrate', 'report'))
    parser.add_argument('cases', nargs='*', help='only cases that match one '
                        'of these regular expressions')
    parser.add_argument('--engines', default=','.join(
        engines.NATIVE + tuple(engines.ENGINES)))
    parser.add_argument('--xsb', default=os.environ.get(
        'XSB', os.path.expanduser('~/3rdparty/xsb-code/XSB/bin/xsb')))
    parser.add_argument('--swipl', default=os.environ.get('SWIPL', 'swipl'))
    parser.add_argument('--size', type=int, default=0,
                        help='which data size to use, 0 is the smallest')
    parser.add_argument('--repeat', type=int, default=3)
    parser.add_argument('--timeout', type=float, default=60)
    parser.add_argument('--check-timeout', type=float, default=300)
    parser.add_argument('--memory', type=int, default=6, metavar='GB')
    parser.add_argument('--jobs', type=int, default=8)
    parser.add_argument('--sample', type=int, default=4,
                        help='calibrate: number of cases for each engine')
    parser.add_argument('--levels', default='1,4,8,12',
                        type=lambda s: [int(x) for x in s.split(',')])
    parser.add_argument('--seed', type=int, default=1)
    parser.add_argument('--output', default=os.path.join(
        base.HERE, 'permute-results'))
    opts = parser.parse_args()
    opts.engines = opts.engines.split(',')
    opts.tabling, opts.keep, opts.warm = 'declared', False, False
    opts.rundir = os.path.join(WORK, 'run-%d' % opts.size)
    os.makedirs(opts.rundir, exist_ok=True)
    cases = [c for c in all_cases(opts.size)
             if not opts.cases or any(re.search(r, c.name)
                                      for r in opts.cases)]
    if opts.command == 'list':
        for c in cases:
            print(c.name)
        print(len(cases), 'cases')
        return
    write_programs(cases)
    store = Store(opts.output + '.json')
    if opts.command != 'report':
        store.data['info'] = {k: v for k, v in vars(opts).items()}
        store.save()
    {'prepare': prepare, 'time': measure, 'check': check,
     'calibrate': calibrate, 'report': report}[opts.command](opts, cases,
                                                             store)


if __name__ == '__main__':
    sys.exit(main())
