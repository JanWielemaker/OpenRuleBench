#!/usr/bin/env python3
"""Measure the basic operations of tabling on XSB and SWI-Prolog.

    python3 micro.py          # writes micro-results.json

Runs micro/*.P three times on both systems and writes the median times.
"""

import json
import os
import re
import shutil
import statistics
import subprocess
import tempfile

import compare as base

GRAPH = 'recursion/tc_d1000_parsize50000_xsb_cyc.P'


def run(engine, program, cwd):
    if engine == 'xsb':
        exe = os.path.expanduser('~/3rdparty/xsb-code/XSB/bin/xsb')
        cmd = [os.environ.get('XSB', exe if os.path.exists(exe) else 'xsb'),
               '--nobanner', '--quietload', '--noprompt',
               '-e', "['%s'],main,halt." % program]
    else:
        cmd = [os.environ.get('SWIPL', 'swipl'), '-f', 'none', '-O',
               '--stack_limit=8g', '--table_space=8g',
               '-g', 'use_module(library(dialect/xsb/source))',
               '-g', 'use_module(library(dialect/xsb))',
               '-g', '[%s],main,halt' % program]
    cpu, _lock = CPU
    out = subprocess.run(cmd, cwd=cwd, text=True, stdin=subprocess.DEVNULL,
                         stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                         timeout=120,
                         preexec_fn=lambda: os.sched_setaffinity(0, {cpu}))
    return {k: float(v) for k, v in
            re.findall(r'^(\w+) ([-\d.e]+)\s*$', out.stdout, re.M)}


base.make_data(1)
CPU = base.claim_cpus(1)[0]
results = {}
for program in 'tabling', 'switch', 'closure':
    runs = {'xsb': [], 'swi': []}
    for _ in range(3):
        for engine in runs:
            with tempfile.TemporaryDirectory(dir=base.WORK) as cwd:
                shutil.copy(os.path.join(base.HERE, 'micro', program + '.P'),
                            cwd)
                os.symlink(os.path.join(base.DATA, GRAPH),
                           os.path.join(cwd, 'par.P'))
                runs[engine].append(run(engine, program, cwd))
    for name in runs['xsb'][0]:
        results[name] = {e: statistics.median(r[name] for r in rs)
                         for e, rs in runs.items()}
        print('%-16s' % name, results[name])
with open(os.path.join(base.HERE, 'micro-results.json'), 'w') as fd:
    json.dump({'results': results}, fd, indent=1)
