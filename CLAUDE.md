# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

OpenRuleBench: a benchmark suite comparing rule engines (XSB, YAP, SWI-Prolog, DLV, Jena, Jess, Drools, OWLIM, ...). It was imported from CVS; see `README.md` for its origin and the differences. Recent work is the SWI-Prolog port, which lives in the `swi/` subdirectories and is mostly a light adaptation of the neighbouring `xsb/` programs. There is nothing to build and there are no unit tests; "tests" are benchmark runs that write timings to result files.

## Layout

`<test>/<system>/`, e.g. `recursion/swi/`. Per test directory:

- `data/`: data generators (Python) and packed data (`*.tgz`), shared by all systems
- `<system>/test.sh`: dispatches to `script_<program>.sh`, which generates or unpacks data if needed, deletes the old result file and runs each program on each data file
- `result_collect.py`: turns the per-system result files into a LaTeX table (`result_*.tex`)
- `readme.txt`: the programs, queries and data in XSB syntax

Every run goes through `scripts/script.sh <result_file> <command...>`, which enforces `TIMEOUT` (seconds, default 1800) and appends `timeout` lines to the result file. The Prolog programs themselves append `loading`/`computing` cputime and walltime lines. `result_collect.py` parses this output, so keep its format, including the misspelled `loading wallitme:`.

`sysconf/system.setup` holds install paths for all engines and is sourced by the top-level `test.sh`.

## Running

Run from the system directory; scripts use relative paths:

```sh
cd recursion/swi && bash test.sh tc                # one program; several names allowed (tc sg wine)
cd recursion/swi && TIMEOUT=60 bash script_wine.sh # or call its script directly
cd recursion/swi && swipl -g "[tc],test('../data/<file>.P'),halt."   # one program on one data file
```

`compound-terms/swi` (bitrev, puzzle, queens), `large-joins/swi` (join1, join2, dblp, mondial), `stratified-negation/swi` (sg, win) and `nonstratified-negation/swi` (ms, win) work the same way. `indexing/swi` uses `make test`, `wordnet/swi` and `lubm/swi` use `bash test.sh` without arguments, and `database-updates/swi` uses `make` (data) followed by `bash script.sh`.

From the top: `bash ./test.sh --systems swi --tests recursion large-joins`. `make clean` in a test directory removes generated files.

## Comparing XSB and SWI-Prolog

`python3 compare/compare.py [regex...]` is the way to compare the two engines; see `compare/README.md`. It runs the programs in `<test>/xsb/` on *both* engines, on the same seeded data, checks that the answers agree and writes `compare/results.{md,json}`. It works in `compare/work/` and leaves the committed result files alone. So `<test>/xsb/*.P` must stay loadable by both engines: use `:- table p/2 as subsumptive`, not `use_subsumptive_tabling`. The `<test>/swi/` programs are the older port, with different tabling in several places; they are not used for the comparison.

`python3 compare/engines.py` adds engines that need their own syntax (clingo, Souffle, Nemo, FlowLog, Picat, Ciao, YAP, Jena, Drools). `compare/engines/convert.pl` generates their programs from the XSB ones, so there are no separate ports to maintain.

Quick check: `python3 compare/compare.py --sizes 1 --repeat 1 --timeout 20 recursion/sg`. Do not run other work while timing: a busy machine changes CPU times, and not equally for both engines.

## Pitfalls

- **The per-directory scripts overwrite tracked files.** The `*result*.txt` files are committed reference results and the scripts `rm` them first. Restore them with git unless new results are intended.
- **Systems are whitelisted per level** in `ALLSYS`/`ALLTEST` in each `test.sh` and `makefile`. Systems a test does not list are skipped. Top-level `test.sh` runs `DEFSYS` (swi and xsb) by default.
- **Python:** the code shared by all systems (`*/data/`, `*/result_collect.py`) is Python 3. The converters in the directories of other systems (`dlv/`, `jess/`, ...) are still Python 2.
- **Random data** is seeded from `$ORB_SEED` (default 1) in `*/data/gen.py`. The committed results used other, unseeded data.
- **`.P` files need SWI-Prolog's XSB emulation.** `swipl -g "[tc],..."` only finds `tc.P` if `library(dialect/xsb/source)` is loaded. The `swi/` scripts rely on the user's `init.pl` for this. With `-f none`, use `-g "use_module(library(dialect/xsb/source))"` first.
- `recursion/swi` and `nonstratified-negation/swi` read the XSB data files (`make syslist=xsb` in `../data`); most other `swi` ports use `syslist=swi`.
- `wine_data.P` is unpacked from `../data/wine_data.tgz` by `script_wine.sh`.
- `database-updates` needs an ODBC database server and is unfinished.
