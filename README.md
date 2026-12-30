# OpenRuleBench

OpenRuleBench is a set of benchmarks for rule engines: Prolog systems with
tabling, Datalog and answer set engines, production rule systems and triple
stores. This repository is an updated version. It makes the benchmarks run on
current systems and compares the engines on the same programs and data.

## Origin

OpenRuleBench was developed at Stony Brook University by Senlin Liang, Paul
Fodor, Hui Wan and Michael Kifer. It is described in:

> S. Liang, P. Fodor, H. Wan and M. Kifer. *OpenRuleBench: an analysis of the
> performance of rule engines*. WWW 2009, pages 601-610.
> <https://doi.org/10.1145/1526709.1526790>

The original was distributed using CVS from
<http://rulebench.projects.semwebcentral.org>, which may no longer be online.
It was imported here in May 2019 (commit `5416026`). The manual and the reports
of 2009, 2010 and 2011 are in [docs](docs). The manual describes the original
scripts and systems. The [report of 2026](docs/OpenRuleBenchReport_2026/report.pdf)
has the results of this version.

This version is maintained by Jan Wielemaker, the author of SWI-Prolog, one of
the systems that is compared. [compare/README.md](compare/README.md) describes
what we do to keep the comparison fair.

## Main differences from the original

- **A new way to compare systems.** The original has a separate program for each
  system, and these differ in more than syntax. The scripts in
  [compare](compare) start from a single program, the one for XSB, and check that
  all systems find the same answers.
  - `compare.py` runs the same XSB programs on both XSB and SWI-Prolog.
  - `engines.py` translates them for clingo, Souffle, Nemo, FlowLog, Picat, Ciao,
    YAP, Jena and Drools.
- **SWI-Prolog was added** as a system, in the `swi` directories.
- **The XSB programs were updated** such that XSB and SWI-Prolog can both load
  them. They now load all data using `load_dync/1`, which is much faster in both
  systems than the `load_dyn/1` that many programs used.
- **The data is reproducible.** Random data is generated from a fixed seed,
  `$ORB_SEED`. The original data was different for each run.
- **The shared scripts use Python 3.** These are the data generators and the
  scripts that collect the results.
- **Incomplete data files were removed**, notably the unpacked copies of the DBLP
  data. The complete data is in `large-joins/data/dblp_data.tgz`.

The programs for the other original systems (Cyc, DLV, Drools, IRIS, Jena, Jess,
OntoBroker, OWLIM, Prova and YAP) are still here, but are **not maintained**.
Several of these systems are no longer available, and some of their scripts
still need Python 2. `compare/engines.py` does not use them.

## The benchmarks

| Directory | Tests |
|---|---|
| `recursion` | transitive closure, same generation, wine ontology |
| `large-joins` | joins of generated relations, DBLP, Mondial |
| `stratified-negation` | same generation and win/not-win with stratified negation |
| `nonstratified-negation` | win/not-win and magic sets, using the well-founded semantics |
| `compound-terms` | bit reversal, N-queens, 16-puzzle |
| `indexing` | lookup using different argument patterns |
| `wordnet` | queries on WordNet |
| `lubm` | Lehigh University Benchmark (university ontology) |
| `database-updates` | needs an ODBC database; the scripts are unfinished |

Most directories have a `readme.txt` that describes the programs, queries and
data.

## Usage

### Comparing systems

You need Python 3, [XSB](https://xsb.sourceforge.net) and
[SWI-Prolog](https://www.swi-prolog.org), and Java for the LUBM data. SWI-Prolog
must be newer than 11.1.2: build it from the
[git sources](https://github.com/SWI-Prolog/swipl-devel) if there is no such
release yet. Start with a quick check:

    python3 compare/compare.py --sizes 1 --repeat 1 --timeout 20 recursion/sg

Then run what you need:

    python3 compare/compare.py --list             # show all cases
    python3 compare/compare.py recursion/tc wine  # select cases
    python3 compare/compare.py                    # everything; takes hours
    python3 compare/engines.py                    # include the other engines

- If `xsb` or `swipl` is not in `$PATH`, use `--xsb` and `--swipl` or set `$XSB`
  and `$SWIPL`.
- `engines.py` skips engines it cannot find.
- Both scripts create the data they need and work in `compare/work`.
- **Use `--output`** to keep the committed results: by default the scripts
  overwrite `compare/results.*` and `compare/engines-results.*`.

See [compare/README.md](compare/README.md) for all details, including how to
create charts.

### Reading the results

The latest committed results are [compare/results.md](compare/results.md) for
XSB and SWI-Prolog and [compare/engines-results.md](compare/engines-results.md)
for all engines. [compare/results-original.md](compare/results-original.md) has the
results of the original programs, before improving those that time out. Each file
starts with the versions and limits that were used.

- Do not run other work while timing. A busy machine changes the times, and not
  equally for each system.
- Look at the individual cases as well as the averages. Cases that do not
  complete on both XSB and SWI-Prolog are not in the averages.
- `engines.py` times the whole run, including reading the program and data.
  `compare.py` reports loading and running the query separately.
- Mention how the systems were built. For example, a PGO build of SWI-Prolog is
  faster than a normal one.

### The original scripts

The original scripts can still be used for `swi` and `xsb`:

    bash ./test.sh --systems swi xsb --tests recursion large-joins
    cd recursion/swi && bash test.sh tc

Paths and the time limit are in `sysconf/system.setup`. For `swi`, most programs
need the XSB emulation. Load it from your SWI-Prolog `init.pl`:

    :- use_module(library(dialect/xsb/source)).

Note that these scripts
**overwrite the committed `*result*.txt` files**. The programs in the `swi`
directories are an older port that differs from the XSB programs, for example in
the tabling they use. Do not use these results to compare the two systems.

## License

The original distribution has no license file that covers all of it. Some parts,
such as the LUBM data generator, have their own terms.
