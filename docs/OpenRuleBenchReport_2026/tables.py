#!/usr/bin/env python3
"""Write the tables of report.tex from the JSON results in ../../compare

    python3 tables.py       # writes tables/*.tex
"""

import json
import os
import statistics

HERE = os.path.dirname(os.path.abspath(__file__))
COMPARE = os.path.join(HERE, '..', '..', 'compare')
FLOOR = 0.02                            # as compare.py

NAMES = {'xsb': 'XSB', 'swi': 'SWI-Prolog', 'yap': 'YAP', 'ciao': 'Ciao',
         'picat': 'Picat', 'clingo': 'clingo', 'souffle': r"Souffl\'e",
         'souffle-c': r"Souffl\'e (C++)", 'nemo': 'Nemo',
         'flowlog': 'FlowLog', 'jena': 'Jena', 'drools': 'Drools'}
# Errors that are caused by the memory limit; others are crashes.
MEMORY = 'nemo', 'drools'
GROUPS = [('xsb', 'swi', 'yap', 'ciao', 'picat'),
          ('clingo', 'souffle', 'souffle-c', 'nemo', 'flowlog'),
          ('jena', 'drools')]


def load(name):
    with open(os.path.join(COMPARE, name + '.json')) as fd:
        return json.load(fd)['results']


MAIN, ENGINES, ORIGINAL = (load(n) for n in
                        ('results', 'engines-results', 'results-original'))


def number(v):
    if v is None:
        return '--'
    return '%.0f' % v if v >= 100 else '%.1f' % v if v >= 10 else '%.2f' % v


def cell(res, key, engine):
    if res['status'] == 'ok':
        return number(res[key])
    if res['status'] == 'error':
        return 'memory' if engine in MEMORY else 'error'
    return {'timeout': 'timeout', 'unsupported': '--'}[res['status']]


def table(name, columns, header, rows):
    """Rows is a list of groups, each a list of rows"""
    path = os.path.join(HERE, 'tables', name + '.tex')
    with open(path, 'w') as fd:
        fd.write('%% Written by tables.py\n\\begin{tabular}{%s}\\hline\n'
                 % columns)
        fd.write('\n'.join(header) + '\\\\ \\hline\\hline\n')
        for group in rows:
            fd.write(' \\\\ \\hline\n'.join(' & '.join(r) for r in group))
            fd.write(' \\\\ \\hline\\hline\n' if group is not rows[-1]
                     else ' \\\\ \\hline\n')
        fd.write('\\end{tabular}\n')


def spans(heads, n):
    return ' & '.join('\\multicolumn{%d}{c|%s}{%s}'
                      % (n, '|' if h is not heads[-1] else '', h)
                      for h in heads)


def engine_table(name, cases, header, columns):
    table(name, columns, header,
          [[[NAMES[e]] + [cell(ENGINES[c][e], 'process_cpu', e)
                          for c in cases] for e in g] for g in GROUPS])


JOIN = ['d1000_relsize%d_cyc' % n for n in (10000, 50000, 250000)]
JOIN_HEAD = ['\\multirow{2}{*}{system} & ' + spans(['a', 'b1', 'b2'], 3) +
             '\\\\ \\cline{2-10}', ' & ' + ' & '.join(['data0', 'data1',
                                                     'data2'] * 3)]
JOIN_COLS = '|c||r|r|r||r|r|r||r|r|r|'


def joins():
    for t, shape in ('join1', ''), ('join1bf', '_bf'), ('join1fb', '_fb'):
        engine_table(t, ['large-joins/join%s_%s/%s' % (shape, r, d)
                         for r in ('a', 'b1', 'b2') for d in JOIN],
                     JOIN_HEAD, JOIN_COLS)
    rows = [[NAMES[e]] + [cell(MAIN['large-joins/join_duplicate_%s/%s'
                                    % (r, d)][e], 'query_cpu', e)
                          for r in ('a', 'b1', 'b2') for d in JOIN]
            for e in ('xsb', 'swi')]
    table('join5', JOIN_COLS, JOIN_HEAD, [rows])
    engine_table('single', ['large-joins/join2', 'large-joins/mondial',
                            'large-joins/dblp', 'recursion/wine'],
                 ['system & Join2 & Mondial & DBLP & Wine'], '|c||r|r|r|r|')


def recursion():
    for prog in 'tc', 'sg':
        if prog == 'tc':
            data = ['tc_d%d_parsize%d' % d for d in (
                (1000, 50000), (1000, 250000), (1000, 500000),
                (2000, 500000), (2000, 1000000))]
        else:
            data = ['sg_d%d_parsize%d_sibsize%d' % (d, p, p // 5)
                    for d, p in ((500, 5000), (1000, 5000), (500, 10000),
                                 (1000, 10000), (500, 20000))]
        for shape in '', '_bf', '_fb':
            engine_table(prog + shape.replace('_', ''),
                         ['recursion/%s%s/%s_%s' % (prog, shape, d, k)
                          for k in ('cyc', 'nocyc') for d in data],
                         ['\\multirow{2}{*}{system} & ' +
                          spans(['cyclic data', 'acyclic data'], 5) +
                          '\\\\ \\cline{2-11}',
                          ' & ' + ' & '.join(['data%d' % i for i in range(5)]
                                             * 2)],
                         '|c||r|r|r|r|r||r|r|r|r|r|')


def negation():
    sg = ['sg_d%d_parsize%d_sibsize%d' % (d, p, p // 5)
          for d, p in ((500, 5000), (1000, 5000), (500, 10000),
                       (1000, 10000), (500, 20000))]
    win = ['win_upper%d' % n for n in (50000, 100000, 250000, 500000, 1000000)]
    engine_table('stratified',
                 ['stratified-negation/sg/' + d for d in sg] +
                 ['stratified-negation/win/' + d for d in win],
                 ['\\multirow{2}{*}{system} & ' +
                  spans(['modified same generation', 'win-not-win'], 5) +
                  '\\\\ \\cline{2-11}',
                  ' & ' + ' & '.join(['data%d' % i for i in range(5)] * 2)],
                 '|c||r|r|r|r|r||r|r|r|r|r|')
    ms = ['ms_d%d_relsize%d' % d for d in (
        (1000, 10000), (1000, 50000), (5000, 100000), (1000, 250000),
        (5000, 500000))]
    cases = (['nonstratified-negation/win/' + d for d in win] +
             ['nonstratified-negation/magicset/' + d for d in ms])
    table('nonstratified', '|c||r|r|r|r|r||r|r|r|r|r|',
          ['\\multirow{2}{*}{system} & ' +
           spans(['win-not-win', 'MS'], 5) + '\\\\ \\cline{2-11}',
           ' & ' + ' & '.join(['data%d' % i for i in range(5)] * 2)],
          [[[NAMES[e]] + [cell(MAIN[c][e], 'query_cpu', e) for c in cases]
            for e in ('xsb', 'swi')]])


def prolog():
    """Tests that are only run on XSB and SWI-Prolog"""
    for name, fmt, sizes, var in (
            ('puzzle', 'puzzle16/steps%d', (14, 16, 18, 20, 22), 'moves'),
            ('queens', 'queens/queens%d', (8, 10, 12, 14), 'queens'),
            ('bitrev', 'bitrev/length%d', (16, 17, 18, 19, 20), '$n$')):
        table(name, '|c||' + 'r|' * len(sizes),
              [var + ' & ' + ' & '.join(map(str, sizes))],
              [[[NAMES[e]] + [cell(MAIN['compound-terms/' + fmt % n][e],
                                   'query_cpu', e) for n in sizes]
                for e in ('xsb', 'swi')]])

    sizes = 50000, 100000, 250000, 500000, 1000000
    rows = []
    for op in 'insert', 'select', 'delete':
        rows.append([])
        for e in 'xsb', 'swi':
            row = [op, NAMES[e]]
            for pat in '(1,i)', '(i,1)', '(i,i)':
                for n in sizes[1::3]:
                    r = MAIN['indexing/test/upper%d_pattern%s' % (n, pat)][e]
                    row.append(number(r['parts'][op]) if r['status'] == 'ok'
                               else r['status'])
            rows[-1].append(row)
    table('indexing', '|c|c||r|r||r|r||r|r|',
          ['\\multicolumn{2}{|c||}{} & ' +
           spans(['p(1,i)', 'p(i,1)', 'p(i,i)'], 2) + '\\\\ \\cline{3-8}',
           'operation & system & ' + ' & '.join(['100K', '1M'] * 3)], rows)

    rows = [[]]
    for c in [c for c in MAIN if c.startswith('wordnet/')]:
        r = MAIN[c]
        rows[0].append([c.split('/')[1]] +
                       [str(r['check']['xsb']['answers'])] +
                       [number(r[e][k]) for k in ('load_cpu', 'query_cpu')
                        for e in ('xsb', 'swi')])
    table('wordnet', '|l||r||r|r||r|r|',
          ['\\multirow{2}{*}{query} & \\multirow{2}{*}{answers} & ' +
           spans(['loading', 'query'], 2) + '\\\\ \\cline{3-6}',
           ' & ' + ' & XSB & SWI' * 2], rows)
    rows = [[]]
    for q in 'query1', 'query2', 'query9':
        r = MAIN['lubm/' + q]
        rows[0].append([q.capitalize(), str(r['check']['xsb']['answers'])] +
                       [number(r[e][k]) for k in ('load_cpu', 'query_cpu')
                        for e in ('xsb', 'swi')])
    table('lubm', '|l||r||r|r||r|r|',
          ['\\multirow{2}{*}{query} & \\multirow{2}{*}{answers} & ' +
           spans(['loading', 'query'], 2) + '\\\\ \\cline{3-6}',
           ' & ' + ' & XSB & SWI' * 2], rows)


def ratio(r, key):
    x, s = r['xsb'], r['swi']
    if x['status'] != 'ok' or s['status'] != 'ok':
        return None
    if None in (x[key], s[key]) or min(x[key], s[key]) < FLOOR:
        return None
    return s[key] / x[key]


def summary():
    rows, titles = [[]], {
        'recursion': 'Datalog recursion', 'large-joins': 'Large joins',
        'stratified-negation': 'Stratified negation',
        'nonstratified-negation': 'Non-stratified negation',
        'compound-terms': 'Function symbols', 'indexing': 'Dynamic indexing',
        'wordnet': 'WordNet', 'lubm': 'LUBM'}
    for t in list(titles) + ['']:
        rs = [r for c, r in MAIN.items() if c.startswith(t + '/') or not t]
        total = [v for v in (ratio(r, 'total_cpu') for r in rs) if v]
        query = [v for v in (ratio(r, 'query_cpu') for r in rs) if v]
        row = [titles.get(t, 'All'), str(len(rs))]
        row += [str(sum(r[e]['status'] == 'ok' for r in rs))
                for e in ('xsb', 'swi')]
        row += [str(len(total))]
        row += ['%.2f' % statistics.geometric_mean(v) for v in (total, query)]
        rows[0].append(row)
    rows.append([rows[0].pop()])
    table('summary', '|l||r|r|r|r||r|r|',
          ['\\multirow{2}{*}{tests} & \\multirow{2}{*}{cases} & '
           '\\multicolumn{2}{c|}{completed} & '
           '\\multirow{2}{*}{compared} & '
           '\\multicolumn{2}{c|}{SWI-Prolog/XSB} \\\\ '
           '\\cline{3-4}\\cline{6-7}',
           ' & & XSB & SWI & & total & query'], rows)

    rows = []
    for g in GROUPS:
        rows.append([])
        for e in g:
            rs = [r for r in ENGINES.values()]
            n = {s: sum(r[e]['status'] == s for r in rs)
                 for s in ('ok', 'timeout', 'error', 'unsupported')}
            rel = [r[e]['process_cpu'] / r['xsb']['process_cpu'] for r in rs
                   if r[e]['status'] == 'ok' and r['xsb']['status'] == 'ok']
            mem = n['error'] if e in MEMORY else 0
            rows[-1].append([NAMES[e]] + [str(v) for v in (
                n['ok'], n['timeout'], mem, n['error'] - mem,
                n['unsupported'])] + ['%.2f' % statistics.geometric_mean(rel)])
    table('engines', '|c||r|r|r|r|r||r|',
          ['system & completed & timeout & memory & error & unsupported & '
           'time/XSB'], rows)


def tuned():
    head = ['\\multirow{2}{*}{test} & \\multirow{2}{*}{data} & ' +
            spans(['XSB', 'SWI-Prolog'], 2) + '\\\\ \\cline{3-6}',
            ' & ' + ' & original & improved' * 2]
    rows = []

    def add(cases):
        rows.append([[label, data] +
                     [cell(src[c][e], 'query_cpu', e) for e in ('xsb', 'swi')
                      for src in (ORIGINAL, MAIN)] for label, data, c in cases])

    for shape, title in (('', '%s(X,Y)'), ('_bf', '%s(1,Y)'),
                         ('_fb', '%s(X,1)'), ('_duplicate', '5*Join1 %s')):
        cases = []
        for r in 'a', 'b1':
            for i in 1, 2:
                c = 'large-joins/join%s_%s/%s' % (shape, r, JOIN[i])
                cases.append((title % r, 'data%d' % i, c))
        add(cases)
    add([('tc(1,Y)', 'data%d, %s' % (i, k + 'lic' if k == 'cyc' else
                                     'acyclic'),
          'recursion/tc_bf/tc_d%s_%s' % (d, k))
         for i, d in ((2, '1000_parsize500000'), (4, '2000_parsize1000000'))
         for k in ('cyc', 'nocyc')])
    table('tuned', '|l|l||r|r||r|r|', head, rows)


def cost():
    """Time per derivation: each edge is combined with each node"""
    cases = [(n, e, 'recursion/tc/tc_d%d_parsize%d_cyc' % (n, e))
             for n, e in ((1000, 50000), (1000, 250000), (1000, 500000),
                          (2000, 500000), (2000, 1000000))]

    def ns(res, engine, count):
        if res['status'] != 'ok':
            return cell(res, 'process_cpu', engine)
        return '%.0f' % (res['process_cpu'] / count * 1e9)

    table('cost', '|c||r|r|r|r|r|',
          ['system & ' + ' & '.join('data%d' % i for i in range(5)) +
           '\\\\\n derivations & ' +
           ' & '.join('%dM' % (n * e // 1000000) for n, e, _ in cases)],
          [[[NAMES[e]] + [ns(ENGINES[c][e], e, n * m) for n, m, c in cases]
            for e in g] for g in GROUPS])


def micro():
    m = load('micro-results')

    def row(text, name, unit, count, loop=0):
        times = [(m[name][e] - loop * m['loop_5M'][e]) / count
                 for e in ('xsb', 'swi')]
        return [text] + ['%.0f %s' % (t * unit[1], unit[0]) if t * unit[1] >= 10
                         else '%.1f %s' % (t * unit[1], unit[0])
                         for t in times]

    ns, s = ('ns', 1e9), ('s', 1)
    switch = [('bindings to undo and redo', 'trail'),
              ('elements of a list needed after resuming', 'term'),
              ('environments', 'depth')]
    rows = [[row('no context', 'trail_0', ns, 2e5)]]
    rows += [[row('%s %s' % (k, text), '%s_%s' % (name, n), ns, 2e5)
              for k, n in (('10', 10), ('100', 100), ('1,000', 1000))]
             for text, name in switch]
    table('switch', '|l||r|r|', ['context & XSB & SWI-Prolog'], rows)
    rows = [
        [row('create and use a table with one answer', 'calls_1M', ns, 1e6),
         row('enumerate a clause and compute', 'loop_5M', ns, 5e6),
         row('same, and add a known answer', 'dup_answers_5M', ns, 5e6)],
        [row(r'\texttt{tc}, recursive call is last', 'forward', ns, 5e7),
         row(r'\texttt{tc}, calculation after the call', 'compute', ns, 5e7)]]
    table('micro', '|l||r|r|', ['operation & XSB & SWI-Prolog'], rows)


# --------------------------------------------------------------------------
# All formulations of the same rules: ../../compare/permute.py
# --------------------------------------------------------------------------

LIMIT = 60                              # seconds, for permute-timing
FACTORS = [1.0 * 10**(i / 10) for i in range(31)]


def direction(variant):
    return variant.replace('-swap', '')


def formulations():
    import sys
    sys.path.insert(0, COMPARE)
    import permute

    engines = [e for g in GROUPS for e in g]
    timing, search = load('permute-timing'), load('permute-search')
    all_cases = permute.all_cases(0)
    cases = [c for c in all_cases if c.name in timing]
    extra = [c for c in all_cases if c.name in search]
    weight = permute.weights(cases)
    refs = {}
    for data, cs in (timing, cases), (search, extra):
        class Store:
            pass
        store = Store()
        store.data = {'results': data}
        refs.update(permute.references(cs, store))

    def outcome(data, case, engine):
        return permute.outcome(data[case.name].get(engine, {}),
                               refs.get((case.benchmark, case.data)))

    res = {(c.name, e): outcome(timing, c, e) for c in cases for e in engines}
    res.update({(c.name, e): outcome(search, c, e)
                for c in extra for e in engines})

    def floor(t):
        return max(t, permute.FLOOR)

    # Completed, mean and sensitivity
    groups = {}
    for c in cases:
        groups.setdefault((c.benchmark, c.data), []).append(c)
    rows = []
    for g in GROUPS:
        rows.append([])
        for e in g:
            ok = [c for c in cases if res[c.name, e][0] == 'ok']

            def mean(factor):
                return permute.wmean_log(
                    [(weight[c.name], res[c.name, e][1] if c in ok
                      else factor * LIMIT) for c in cases])
            spread = []
            for cs in groups.values():
                ts = [floor(res[c.name, e][1]) if c in ok else LIMIT
                      for c in cs]
                spread.append(max(ts) / min(ts))
            rows[-1].append(
                [NAMES[e], '%.0f\\%%' % (100 * sum(weight[c.name] for c in ok)),
                 number(mean(10)), number(mean(2)),
                 '%.1f' % statistics.geometric_mean(spread)])
    table('formulations', '|c||r||r|r||r|',
          ['\\multirow{2}{*}{system} & \\multirow{2}{*}{completed} & '
           '\\multicolumn{2}{c||}{mean time, failure is} & '
           '\\multirow{2}{*}{worst/best} \\\\ \\cline{3-4}',
           ' & & $10\\times$ limit & $2\\times$ limit &'], rows)

    # Best and worst time
    def ranges(name, columns):
        rows = []
        for g in GROUPS:
            rows.append([])
            for e in g:
                row = [NAMES[e]]
                for _, cs in columns:
                    rs = [res[c.name, e] for c in cs]
                    ts = [t for s, t in rs if s == 'ok']
                    if all(s in ('unsupported', None) for s, _ in rs):
                        row += ['--', '--']
                    elif not ts:
                        row += ['fail', 'fail']
                    else:
                        row += [number(min(ts)), number(max(ts))
                                if len(ts) == len(rs) else 'fail']
                rows[-1].append(row)
        n = len(columns)
        table(name, '|c||' + '|'.join(['r|r|'] * n),
              ['\\multirow{2}{*}{system} & ' +
               spans([h for h, _ in columns], 2) +
               '\\\\ \\cline{2-%d}' % (2 * n + 1),
               ' & ' + ' & '.join(['best', 'worst'] * n)], rows)

    def select(cs, benchmark, data=''):
        return [c for c in cs if c.benchmark == benchmark and
                c.data.endswith(data)]

    ranges('range1', [
        ('\\texttt{tc(X,Y)}', select(cases, 'tc-ff', '_cyc')),
        ('\\texttt{tc(1,Y)}', select(cases, 'tc-bf', '_cyc')),
        ('\\texttt{sg(X,Y)}', select(cases, 'sg-ff', '_cyc')),
        ('\\texttt{a(X,Y)}', select(cases, 'a-ff', '_cyc')),
        ('\\texttt{a(X,1)}', select(cases, 'a-fb', '_cyc'))])
    ranges('range2', [
        ('Modified \\texttt{sg}', select(extra, 'negation')),
        ('Mondial', select(extra, 'mondial')),
        ('DBLP', select(extra, 'dblp')),
        ('Wine', select(extra, 'wine'))])

    # Best direction for the recursion
    rows = []
    for g in GROUPS:
        rows.append([])
        for e in g:
            row = [NAMES[e]]
            for kind in '_cyc', '_nocyc':
                for q in 'tc-ff', 'tc-bf', 'tc-fb':
                    best = {}
                    for c in select(cases, q, 'parsize50000' + kind):
                        status, t = res[c.name, e]
                        if status == 'ok':
                            d = direction(c.variant)
                            best[d] = min(floor(t), best.get(d, 1e9))
                    good = [d for d in ('left', 'right', 'double')
                            if d in best and
                            best[d] <= 1.2 * min(best.values())]
                    row.append('fail' if not best else 'any'
                               if len(good) == 3 else ', '.join(good))
            rows[-1].append(row)
    qs = [r'\texttt{%s}' % q for q in ('tc(X,Y)', 'tc(1,Y)', 'tc(X,1)')]
    table('direction', '|c||l|l|l||l|l|l|',
          ['\\multirow{2}{*}{system} & ' +
           spans(['cyclic data', 'acyclic data'], 3) + '\\\\ \\cline{2-7}',
           ' & ' + ' & '.join(qs * 2)], rows)

    # Performance profile
    best = {c.name: min(floor(res[c.name, e][1]) for e in engines
                        if res[c.name, e][0] == 'ok') for c in cases}
    with open(os.path.join(HERE, 'tables', 'profile.tex'), 'w') as fd:
        fd.write('% Written by tables.py\n')
        for title, names in (
                ('Prolog-based systems', GROUPS[0]),
                ('Other systems and SWI-Prolog',
                 ('swi',) + GROUPS[1] + GROUPS[2])):
            fd.write('\\begin{tikzpicture}\\begin{semilogxaxis}'
                     '[profile,title={%s}]\n' % title)
            for e in names:
                pts = []
                for f in FACTORS:
                    pts.append('(%.3f,%.1f)' % (f, 100 * sum(
                        weight[c.name] for c in cases
                        if res[c.name, e][0] == 'ok' and
                        floor(res[c.name, e][1]) <= f * best[c.name] * 1.0001)))
                fd.write('\\addplot%s coordinates {%s};\n'
                         '\\addlegendentry{%s}\n'
                         % ('[black,very thick]' if e == 'swi' else
                            '+[mark=none,thick]', ' '.join(pts), NAMES[e]))
            fd.write('\\end{semilogxaxis}\\end{tikzpicture}\n')


def calibration():
    cal = json.load(open(os.path.join(COMPARE, 'permute-results.json')))[
        'calibration']
    levels = sorted(cal, key=int)
    rows = []
    for g in GROUPS:
        rows.append([])
        for e in g:
            row = [NAMES[e]]
            for level in levels[1:]:
                rel = [statistics.median(runs) / statistics.median(cal['1'][k])
                       for k, runs in cal[level].items()
                       if k.split()[0] == e and None not in runs
                       and None not in cal['1'][k]]
                row.append('%.2f' % statistics.geometric_mean(rel))
            rows[-1].append(row)
    table('calibration', '|c||' + 'r|' * len(levels[1:]),
          ['system & ' + ' & '.join('%s jobs' % n for n in levels[1:])], rows)


def transfer():
    """Is the formulation that is best on small data best on more data?"""
    import sys
    sys.path.insert(0, COMPARE)
    import permute

    def seconds(res):
        ok = [r['process_cpu'] for r in res.get('runs') or []
              if r.get('status') == 'ok']
        return max(0.1, statistics.median(ok)) if ok else None

    times = {e: {} for g in GROUPS for e in g}
    for i, name in enumerate(('permute-timing', 'permute-results-1')):
        res = load(name)
        for c in permute.all_cases(i):
            key = c.benchmark, c.data.rsplit('_', 1)[-1]
            for e in times:
                times[e].setdefault(key, ({}, {}))[i][c.variant] = seconds(
                    res.get(c.name, {}).get(e, {}))
    rows = []
    for g in GROUPS:
        rows.append([])
        for e in g:
            loss, failed = [], 0
            for small, large in times[e].values():
                small = {v: t for v, t in small.items() if t}
                if not small or not any(large.values()):
                    continue
                t = large.get(min(small, key=small.get))
                if t:
                    loss.append(t / min(v for v in large.values() if v))
                else:
                    failed += 1
            rows[-1].append([NAMES[e], str(len(loss) + failed), str(failed),
                             str(sum(v <= 1.1 for v in loss)),
                             '%.2f' % statistics.geometric_mean(loss),
                             '%.2f' % max(loss)])
    table('transfer', '|c||r|r|r||r|r|',
          [r'\multirow{2}{*}{system} & \multirow{2}{*}{queries} & '
           r'\multirow{2}{*}{fails} & \multirow{2}{*}{within 10\%} & '
           r'\multicolumn{2}{c|}{time/best} \\ \cline{5-6}',
           ' & & & & mean & largest'], rows)


if __name__ == '__main__':
    joins(); recursion(); negation(); prolog(); summary(); tuned()
    cost(); micro(); formulations(); calibration(); transfer()
