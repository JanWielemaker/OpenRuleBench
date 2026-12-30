# Comparing XSB and SWI-Prolog

    python3 compare/compare.py                         # everything; takes hours
    python3 compare/compare.py --sizes 1 --repeat 1    # smallest data sets
    python3 compare/compare.py recursion/tc wine       # select by regular expression
    python3 compare/compare.py --list

This writes `compare/results.md` and `compare/results.json`; use `--output` for
another name. Data and run directories are in `compare/work/`; the result files
elsewhere in the repository are not touched. Use `--xsb` and `--swipl` (or
`$XSB` and `$SWIPL`) to select the executables. LUBM needs `java` for its data
generator.

## What makes it fair

- **Same program.** Both engines run the files in `<test>/xsb/`, not the older
  ports in `<test>/swi/`. Those differ in ways that matter, e.g. variant instead
  of subsumptive tabling, or `\+` without tabling instead of `tnot`. The few
  XSB-only spellings were replaced by ones both engines accept:
  `:- table p/2 as subsumptive`, `load_dync/1` and `term_to_atom/2`.
- **Same data.** Data is generated once, from a fixed seed (`--seed`).
- **Same answers.** After the timing, a separate run writes all answers and
  compares their number and contents.
- **Same limits.** Time, memory and C-stack limits are the same. SWI-Prolog's
  stack and table limits are raised to the memory limit, as XSB has none.
- **No user configuration.** SWI-Prolog runs with `-f none`. A personal
  `init.pl` may e.g. set `prefer_rationals`, which affects arithmetic.
- **Optimised arithmetic in both.** XSB always compiles arithmetic, SWI-Prolog
  does so with `-O`.
- **Compilation is not measured**, only loading the data and running the query.
- **Same core.** The runs of a case alternate between the engines, on one
  physical core. The median is reported. `--jobs N` runs N cases at a time;
  this slows both engines, and not evenly, so use it only to explore.
  `--screen N` first runs everything once, N at a time, and then times only
  what completed. That saves waiting for the same time limit again.
- **Interrupted runs.** Progress is saved in `OUTPUT.partial.json`. Add
  `--resume` to the same command to continue.

## Reading the results

- Loading: all data files only hold facts and are loaded using `load_dync/1`.
  This reads them as data on both engines. `load_dyn/1`, which the original
  programs used in many places, handles each fact as source code. That made XSB
  about ten times slower to load and SWI-Prolog two to three times. With
  `load_dync/1` the data is dynamic in SWI-Prolog. That is as fast as static,
  except for versions between 9d4307444 (9 Dec 2026) and 530e11753.
- Indexes: XSB creates them while loading. SWI-Prolog creates them when a
  query first needs them. To make the load and query columns comparable, each
  program first runs once on SWI-Prolog, untimed, to find the indexes its query
  creates. The timed runs create these at the end of `load_dyn/1` and
  `load_dync/1` (`index.pl`). This is part of the load time and also shown as
  *index SWI*. Programs that hold their own facts, such as `wine`, are not
  affected. Use `--no-warm` to leave creating indexes to the query.
- The *total* (load + query) includes creating the indexes either way.
- Cases that do not complete on both engines are not in the means. Look at them
  separately: a mean over the rest hides them.
- XSB's clock has a resolution of 1 ms.
- `--tabling variant` turns all subsumptive tables into variant tables, for both
  engines.
- How the engines were built matters. The report shows the SWI-Prolog build
  type. XSB is normally built with `-O3`.

## Changed programs

The XSB programs are those of the original benchmark, except for these. The
original versions needlessly time out on systems that use tabling:

- `large-joins/xsb/join1/join*`: table all derived predicates. The original only
  tables the predicate that is queried or, for `join_duplicate*`, nothing. The
  others are then computed again for each duplicate answer.
- `recursion/xsb/tc_bf`: use left recursion. Right recursion creates a table for
  each node that can be reached. `engines.py` uses the original rules for the
  engines that do not evaluate the query top-down.

`results-original.*` has the results using the original programs.

## Updating a part of the results

After changing an engine or some programs, use `--reuse` to get the results that
are still valid from a file and `--run` to select what must run. For example, to
run SWI-Prolog on everything and XSB only on `join1`:

    python3 compare/compare.py --reuse compare/results.json \
        --run swi --run 'xsb:large-joins/join_'

Both `compare.py` and `engines.py` support this. They stop if the reused results
were made using another version of the engine, other limits or other data. The
machine must also be equally idle, which they cannot verify.

`database-updates` is not included: it needs an ODBC database server and its
scripts were never finished.

## All formulations of a program

`permute.py` compares the engines on all reasonable ways to write the same
query: the order of the goals and the direction of the recursion. See
`permute.py --help` for its commands and
[evaluation.md](../docs/OpenRuleBenchReport_2026/evaluation.md) for the method.

    python3 compare/permute.py list
    python3 compare/permute.py time --jobs 2
    python3 compare/permute.py check --jobs 8
    python3 compare/permute.py report

Use two jobs for timing: more jobs slow down some engines much more than others.
The results are:

| File | Contents |
|---|---|
| `permute-timing.*` | smallest data, 2 jobs |
| `permute-search.*` | larger programs (dblp, mondial, negation, wine), 4 jobs |
| `permute-results-1.*` | next data size, 8 jobs, run once |
| `permute-results.*` | smallest data, 8 jobs, and the calibration |

`micro.py` measures the basic operations of tabling on XSB and SWI-Prolog using
the programs in `micro/` and writes `micro-results.json`.

## Charts

`chart.pl` turns the JSON files of `compare.py` and `engines.py` into an SVG
chart. It uses `compare.pl` of the
[SWI-Prolog benchmarks](https://github.com/SWI-Prolog/bench.git) to draw it. This
is found in `~/src/swipl-devel/bench`, `$SWIPL_BENCH` or using `--bench=DIR`.

    cd compare
    swipl chart.pl --metric=total -o results.svg results.json
    swipl chart.pl --metric=total -o results-variant.svg \
        --systems=swi,swi-variant,xsb,xsb-variant results.json results-variant.json
    swipl chart.pl -o engines-prolog.svg --max=32 \
        --systems=swi,xsb,yap,ciao,picat engines-results.json
    swipl chart.pl -o engines-rules.svg --max=32 \
        --systems=swi,xsb,clingo,souffle,souffle-c,nemo,flowlog,jena,drools \
        engines-results.json

- The first system is the base. There is place for eight others.
- Only cases that all these systems tried are shown. If the base did not complete
  a case there is no ratio. Other failures are shown as text and are not in the
  geometric mean, so a system that fails on the hard cases looks better there.
- Answers that differ from those of SWI-Prolog are shown as *different answers*
  and not as a time.
- Times below 0.02 s are not compared, as in the report of `compare.py`. This
  does not apply to the time of the whole run (`--metric=process`).
- `--table=FILE` writes the numbers as a Markdown table, `--tests=REGEX` selects
  cases and `--metric=query` compares the query time of XSB and SWI-Prolog.

## More engines

    python3 compare/engines.py                         # XSB, SWI-Prolog and all others
    python3 compare/engines.py --engines xsb,swi,clingo --sizes 1 recursion

This runs `recursion`, `large-joins` and `stratified-negation` on engines that
cannot run the XSB programs and writes `compare/engines-results.{md,json}`.
Engines that are not found are skipped. An interrupted run can be continued using
the same options and `--resume`.

- `engines/convert.pl` translates the rules of the XSB program and the data. It
  only uses the rules the query needs. Facts are indexed for the ways they are
  called, as SWI-Prolog and YAP find at runtime.
- The time is the CPU time of the whole run, including reading or compiling the
  rules and data, as not all engines have a separate load and query phase.
- Answers are compared to those of SWI-Prolog.
- clingo, Souffle and Nemo compute all relations, also if the query has a bound
  argument.
- `souffle` is the interpreter and `souffle-c` the program compiled to C++. The
  C++ compilation takes several seconds and is not included in the time.
- FlowLog compiles the program to Rust, which is not included in the time. We use
  one worker, `--str-intern` and the runtime from `~/3rdparty/flowlog`. The
  released runtime only works with a released compiler.
- Souffle, Nemo and FlowLog have no compound terms or, as we use them, floats. `typed.pl`
  replaces compound terms by columns. They cannot run programs with recursion
  through negation (`win`, `magicset`), reported as `-`.
- `nonstratified-negation` can be selected, but only XSB and SWI-Prolog
  implement the well-founded semantics. Expect other answers for `win`.
- `engines/yap-tc-loop.pl`: YAP 8.0.2 loops on right recursive `tc` with a cycle.
- `engines/nemo-import.rls`: Nemo 0.10.1 derives wrong answers from imported
  facts. `typed.pl` works around this by copying these facts.

### Jena and Drools

Maven downloads the libraries to `compare/work/java`. If it complains about
`JAVA_HOME`, this variable refers to a Java version that is not installed.

    cd compare
    for e in jena drools; do
      mvn -B -f engines/java/$e/pom.xml dependency:copy-dependencies \
          -DoutputDirectory=$PWD/work/java/$e/lib
    done

- The time includes starting Java and reading the rules. This takes 2 to 4
  seconds for Drools, which translates the rules to Java. The compilation of the
  Java code around it is not included.
- Jena uses backward rules, tabled as in the XSB program. `engines/java.pl`
  describes how relations are represented as triples. `noValue` in backward
  rules only considers facts, so programs that negate a derived predicate are
  reported as `-`.
- Drools fires a rule for each derivation. The working memory uses equality,
  which removes duplicates. This is faster than the `not` conditions used in the
  original programs. Lower strata have a higher salience.
