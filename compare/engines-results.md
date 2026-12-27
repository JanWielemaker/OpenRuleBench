# More engines on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-113-g611293f6b
- clingo: clingo version 5.8.3
- picat: Picat version 4.0#5
- ciao: Ciao 1.25.0 (2025-06-21 10:37:14 +0200) [LINUXx86_64]
- yap: YAP 8.0.2-d116999c (compiled  2026-12-04T16:33:55@owly)
- souffle: Version: 2.5 (2.5)
- souffle-c: Version: 2.5 (2.5)
- nemo: nemo-cli 0.10.1
- Runs: 1 per engine, 4 case(s) at a time, one core each
- Limits: 90 s, 12 GB
- Load at start: 6.1
- Data seed: 1

CPU seconds (median) for the whole run: start, read (and compile) the rules and data and compute all answers. `!`: the answers differ from those of SWI-Prolog, `?`: the answers could not be checked, `-`: the engine does not support the program.

## Summary

Geometric mean of the time relative to XSB, over the cases both completed.

| engine | cases | completed | time/XSB | answers differ |
|---|--:|--:|--:|--:|
| xsb | 27 | 27 | 1.00 | 0 |
| swi | 27 | 27 | 0.73 | 0 |
| clingo | 27 | 27 | 2.84 | 0 |
| picat | 27 | 26 | 1.92 | 0 |
| ciao | 27 | 25 | 6.88 | 0 |
| yap | 27 | 22 | 0.81 | 0 |
| souffle | 26 | 26 | 0.75 | 0 |
| souffle-c | 26 | 26 | 0.61 | 0 |
| nemo | 26 | 26 | 4.55 | 0 |

## recursion

| case | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| tc/tc_d1000_parsize50000_cyc | 4.97 | 3.59 | 11.28 | 10.23 | 18.54 | timeout | 1.70 | 0.90 | 32.86 |
| tc_bf/tc_d1000_parsize50000_cyc | 2.51 | 1.54 | 11.22 | 3.49 | 10.02 | timeout | 1.58 | 0.89 | 29.33 |
| tc_fb/tc_d1000_parsize50000_cyc | 0.44 | 0.22 | 10.99 | 2.45 | 16.37 | 0.40 | 4.82 | 4.53 | 27.81 |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 1.41 | 1.21 | 6.03 | 1.79 | 8.66 | 2.06 | 1.65 | 1.37 | 18.69 |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 1.13 | 0.98 | 5.97 | 1.15 | 4.69 | 0.78 | 1.57 | 1.37 | 13.46 |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 1.58 | 1.02 | 4.45 | 1.29 | 6.56 | 0.89 | 2.25 | 2.13 | 13.85 |
| tc/tc_d1000_parsize50000_nocyc | 1.76 | 1.39 | 3.17 | 3.38 | 5.78 | 2.68 | 0.54 | 0.36 | 5.73 |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.99 | 0.53 | 4.69 | 1.51 | 3.90 | 1.21 | 0.70 | 0.52 | 6.21 |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.52 | 0.22 | 5.84 | 3.25 | 12.25 | 0.21 | 0.95 | 0.87 | 6.69 |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 1.13 | 1.13 | 4.39 | 1.14 | 9.91 | 1.93 | 0.88 | 0.72 | 7.01 |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.95 | 0.44 | 5.08 | 0.29 | 2.61 | 0.35 | 0.85 | 0.71 | 8.03 |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 1.32 | 0.44 | 3.23 | 0.51 | 5.38 | 0.95 | 2.36 | 1.93 | 12.21 |
| wine | 1.45 | 3.53 | 2.31 | 26.54 | error | error | 1.82 | 1.17 | 3.86 |

## large-joins

| case | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| join_a/d1000_relsize10000_cyc | 10.41 | 6.81 | 9.27 | 3.92 | 8.79 | 4.78 | 3.32 | 2.90 | 39.80 |
| join_b1/d1000_relsize10000_cyc | 0.83 | 0.68 | 1.22 | 1.08 | 3.16 | 0.46 | 0.14 | 0.16 | 0.65 |
| join_b2/d1000_relsize10000_cyc | 0.10 | 0.12 | 0.08 | 0.25 | 1.29 | 0.11 | 0.03 | 0.02 | 0.07 |
| join_bf_a/d1000_relsize10000_cyc | 0.09 | 0.15 | 8.99 | 1.08 | 2.92 | 0.22 | 3.26 | 2.90 | 36.01 |
| join_bf_b1/d1000_relsize10000_cyc | 0.08 | 0.10 | 0.65 | 0.49 | 1.74 | 0.13 | 0.10 | 0.09 | 0.41 |
| join_bf_b2/d1000_relsize10000_cyc | 0.07 | 0.10 | 0.07 | 0.27 | 1.20 | 0.09 | 0.02 | 0.01 | 0.05 |
| join_fb_a/d1000_relsize10000_cyc | 2.08 | 0.66 | 9.08 | 1.50 | 4.16 | 0.50 | 3.80 | 3.84 | 34.13 |
| join_fb_b1/d1000_relsize10000_cyc | 0.17 | 0.12 | 0.67 | 0.42 | 1.75 | 0.13 | 0.13 | 0.11 | 0.41 |
| join_fb_b2/d1000_relsize10000_cyc | 0.08 | 0.10 | 0.07 | 0.21 | 1.18 | 0.09 | 0.02 | 0.02 | 0.05 |
| join2 | 0.75 | 0.71 | 7.14 | 1.24 | 1.14 | 1.08 | 0.30 | 0.24 | 4.35 |
| dblp | 39.17 | 11.65 | 8.22 | timeout | timeout | error | 2.63 | 2.98 | 3.70 |
| mondial | 1.17 | 0.40 | 0.43 | 4.61 | 10.99 | 0.39 | 0.07 | 0.06 | 0.15 |

## stratified-negation

| case | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| sg/sg_d500_parsize5000_sibsize1000 | 1.85 | 1.80 | 6.91 | 2.23 | 66.88 | timeout | 2.50 | 2.25 | 20.57 |
| win/win_upper50000 | 1.04 | 0.65 | 0.36 | 2.68 | 6.36 | 0.42 | - | - | - |
