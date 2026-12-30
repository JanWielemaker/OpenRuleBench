# Design of the final evaluation

Status: draft, based on a pilot with `compare/permute.py`.

## Questions and what answers them

| Question | Measurement |
|---|---|
| What can the engine do? | *optimal*: best formulation plus documented options and declarations |
| What does a user get who does not know the engine? | *formulations*: all reasonable formulations, default settings |
| How does it relate to the old reports? | *original*: the program as published |

## Formulations

- One source for all engines; the programs are generated from it.
- Vary the order of the goals, and right, left and double recursion.
- Not included: orders that are unsafe for negation or arithmetic, and orders
  that add a Cartesian product.
- Programs with too many orders (wine): a random sample, with the same seed
  for all engines.
- Same declarations for all: the query predicate has the tabling of the
  original program, all other derived predicates are tabled, and facts are
  indexed for the way they are called if the engine needs a declaration.
- One moderate data size, cyclic and acyclic where available.

The *optimal* program is chosen on the small data size and measured on all
sizes, so it is not tuned to the data. The pilot tests whether the best
formulation stays the best on the next size.

## Failures

- Timeout, out of memory and crash are failures; causes are listed apart.
- A wrong answer is a failure and is mentioned explicitly.
- Not supported by the engine: left out and shown as n/a.

## Reported

1. Percentage completed.
2. Performance profile: percentage solved within a factor of the fastest
   engine. Needs no penalty for failures.
3. Geometric mean, a failure counts as 10 times the limit. Also with 2 times,
   to show whether the ranking depends on the penalty.
4. Best, median and worst formulation for each query.

Weights: families (tc, sg, joins, ...) count equally, then the queries in a
family, then the formulations and data sets of a query.

## Using several cores

Jobs run on separate physical cores, in random order, so that what else is
running does not favour an engine. Every repeat is a separate pass over all
cases, so a disturbance does not hit all repeats of one case. Engines run on
one core each.

Parallel runs share the level 3 cache, memory bandwidth and clock frequency.
This matters more for engines that use much memory. Hence:

`permute.py calibrate` ran 48 programs (4 for each engine, 0.5-15 s) three
times on a machine with 16 cores in two groups that each share a level 3
cache. Time relative to one job at a time:

| jobs | least affected | SWI-Prolog | XSB | most affected |
|---:|---:|---:|---:|---:|
| 2 | 0.98 | 0.99 | 1.03 | 1.04 |
| 4 | 1.00 | 1.11 | 1.23 | 1.23 |
| 8 | 1.16 | 1.73 | 1.81 | 1.81 |
| 12 | 1.22 | 1.95 | 2.12 | 2.12 |

With 8 jobs, comparing engines is off by up to 1.6 times, and repeating does
not help as the error is systematic. Hence:

1. *Screening*, 8 jobs: what completes, and are the answers right?
2. *Timing*, 2 jobs, one for each level 3 cache: everything that completed.
   What timed out just above the limit in screening is timed as well.
3. Differences below 10% are not reported as differences.

## Cost

Screening uses twice the time limit, because the slowdown would otherwise turn
slow programs into failures. With 8 jobs the average slowdown is below 2 for
all engines; the largest for one program was 3.0. Programs up to 10 s are
timed three times, slower ones once: their relative noise is small and they
take most of the time.

| Part | Screening, 8 jobs | Timing, 2 jobs |
|---|---:|---:|
| original, 101 cases, all sizes, 12 engines, limit 120 s | 2.0 h | 2.4 h |
| optimal, the same | at most 2.0 h | at most 2.4 h |
| formulations of tc, sg and joins, 126 cases, limit 60 s | 0.9 h | 1.3 h |
| SWI-Prolog and XSB, all 167 cases, three times | | 2.6 h |

Together about 14 hours: an evening and a night. These are estimates from the
existing results. More formulations add to this.

## Coverage still missing

- Formulations for dblp, mondial, win, stratified sg and a sample of wine.
- Recursion with work after the recursive call, mutual recursion, and rules
  with more than three goals.
- Separate times for compiling rules, loading data and running the query for
  all engines.
