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


MAIN, ENGINES, TUNED = (load(n) for n in
                        ('results', 'engines-results', 'results-tuned'))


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
            ' & ' + ' & original & tuned' * 2]
    rows = []

    def add(cases):
        rows.append([[label, data] +
                     [cell(src[c][e], 'query_cpu', e) for e in ('xsb', 'swi')
                      for src in (MAIN, TUNED)] for label, data, c in cases])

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
    add([('p(1,i)', '%dK' % (n // 1000) if n < 1000000 else '1M',
          'indexing/test/upper%d_pattern(1,i)' % n)
         for n in (50000, 100000, 1000000)])
    table('tuned', '|l|l||r|r||r|r|', head, rows)


if __name__ == '__main__':
    joins(); recursion(); negation(); prolog(); summary(); tuned()
