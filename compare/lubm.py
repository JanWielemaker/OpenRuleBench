"""Generate the LUBM data as Prolog facts.

Runs the UBA generator and translates its OWL files:

    <ub:C rdf:about="X"/>               'C'('X').
    <ub:p>text</ub:p> in X              'p'('X','text').
    <ub:p rdf:resource="Y"/> in X       'p'('X','Y').
    <ub:p><ub:C rdf:about="Y"/></ub:p>  'p'('X','Y').  'C'('Y').

This replaces lubm/xsb/owl2rules, which needs the XML library of one of the
engines.  RDF is a set, so a statement that appears in several files is
written once.
"""

import concurrent.futures as cf
import glob
import os
import subprocess
import tempfile
import xml.etree.ElementTree as ET

RDF = '{http://www.w3.org/1999/02/22-rdf-syntax-ns#}'
ONTO = 'http://www.lehigh.edu/%7Ezhp2/2004/0401/univ-bench.owl'
UB = '{' + ONTO + '#}'


def atom(text):
    return "'" + text.replace('\\', '\\\\').replace("'", "''") + "'"


def translate(path):
    facts = []

    def instance(elem):
        ident = elem.get(RDF + 'about') or elem.get(RDF + 'ID')
        facts.append((elem.tag[len(UB):], ident))
        for prop in elem:
            values = [prop.get(RDF + 'resource')]
            if values[0] is None:
                values = [instance(sub) for sub in prop] or [prop.text or '']
            for value in values:
                facts.append((prop.tag[len(UB):], ident, value))
        return ident

    for elem in ET.parse(path).getroot():
        if elem.tag.startswith(UB):
            instance(elem)
    return facts


def generate(classpath, outdir, univs):
    with tempfile.TemporaryDirectory(dir=outdir) as tmp:
        subprocess.run(['java', '-classpath', classpath,
                        'edu.lehigh.swat.bench.uba.Generator',
                        '-univ', str(univs), '-onto', ONTO],
                       cwd=tmp, check=True, stdout=subprocess.DEVNULL)
        files = sorted(glob.glob(os.path.join(tmp, 'University*.owl')))
        assert files, 'the LUBM generator produced no files'
        facts = {}
        with cf.ProcessPoolExecutor(8) as pool:
            for part in pool.map(translate, files, chunksize=4):
                facts.update(dict.fromkeys(part))
    # Keep the clauses of a predicate together
    with open(os.path.join(outdir, 'univs.P'), 'w', encoding='latin-1') as fd:
        for fact in sorted(facts, key=lambda f: (f[0], len(f))):
            fd.write('%s(%s).\n' % (atom(fact[0]),
                                    ','.join(map(atom, fact[1:]))))
