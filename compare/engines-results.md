# More engines on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-160-ga9770cc00
- clingo: clingo version 5.8.3
- picat: Picat version 4.0#5
- ciao: Ciao 1.25.0 (2025-06-21 10:37:14 +0200) [LINUXx86_64]
- yap: YAP 8.0.2-d116999c (compiled  2026-12-04T16:33:55@owly)
- souffle: Version: 2.5 (2.5)
- souffle-c: Version: 2.5 (2.5)
- nemo: nemo-cli 0.10.1
- flowlog: flowlog-compiler 0.9.1
- jena: 6.4.0, openjdk 25.0.5.1 2026-11-17
- drools: 10.2.0, openjdk 25.0.5.1 2026-11-17
- Runs: 3 per engine, 1 case(s) at a time, one core each
- Limits: 120 s, 12 GB
- Load at start: 2.4
- Data seed: 1
- Results from an earlier run: XSB 64 of 101, clingo 101 of 101, picat 101 of 101, ciao 101 of 101, yap 101 of 101, souffle 101 of 101, souffle-c 101 of 101, nemo 101 of 101, flowlog 101 of 101, jena 101 of 101, drools 101 of 101

CPU seconds (median) for the whole run: start, read (and compile) the rules and data and compute all answers. `!`: the answers differ from those of SWI-Prolog, `?`: the answers could not be checked, `-`: the engine does not support the program.

## Summary

Geometric mean of the time relative to XSB, over the cases both completed.

| engine | cases | completed | time/XSB | answers differ |
|---|--:|--:|--:|--:|
| xsb | 101 | 99 | 1.00 | 0 |
| swi | 101 | 101 | 0.47 | 0 |
| clingo | 101 | 89 | 4.95 | 0 |
| picat | 101 | 97 | 2.03 | 0 |
| ciao | 101 | 82 | 8.28 | 0 |
| yap | 101 | 89 | 0.90 | 0 |
| souffle | 96 | 96 | 0.73 | 0 |
| souffle-c | 96 | 96 | 0.57 | 0 |
| nemo | 96 | 65 | 8.28 | 0 |
| flowlog | 96 | 96 | 0.63 | 0 |
| jena | 91 | 77 | 4.52 | 0 |
| drools | 96 | 35 | 31.08 | 0 |

## recursion

| case | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| tc/tc_d1000_parsize50000_cyc | 3.66 | 2.58 | 8.79 | 6.55 | 13.52 | timeout | 1.25 | 0.77 | 24.62 | 1.74 | 56.01 | timeout |
| tc_bf/tc_d1000_parsize50000_cyc | 0.08 | 0.07 | 8.78 | 0.97 | 2.66 | 0.20 | 1.22 | 0.76 | 24.66 | 1.71 | 0.69 | timeout |
| tc_fb/tc_d1000_parsize50000_cyc | 0.08 | 0.07 | 8.77 | 2.22 | 13.51 | 0.21 | 0.03 | 0.02 | 24.57 | 1.71 | 0.94 | timeout |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 1.21 | 0.79 | 2.63 | 1.53 | 8.04 | 1.65 | 1.47 | 1.26 | 12.41 | 0.38 | 6.37 | 23.00 |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.99 | 0.67 | 2.63 | 1.12 | 4.49 | 0.68 | 1.19 | 0.95 | 12.34 | 0.38 | 2.42 | 21.81 |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 1.28 | 0.76 | 2.62 | 1.23 | 6.24 | 0.72 | 1.19 | 0.98 | 12.39 | 0.38 | 2.92 | 21.96 |
| tc/tc_d1000_parsize50000_nocyc | 1.02 | 0.92 | 2.67 | 1.96 | 4.82 | 1.36 | 0.50 | 0.34 | 4.52 | 0.61 | 11.89 | 21.39 |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.10 | 0.07 | 2.66 | 1.08 | 2.65 | 0.20 | 0.45 | 0.32 | 4.39 | 0.60 | 0.70 | 19.98 |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.10 | 0.07 | 2.66 | 2.40 | 11.38 | 0.21 | 0.02 | 0.02 | 4.42 | 0.60 | 0.99 | 19.59 |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.78 | 0.52 | 1.48 | 0.62 | 5.05 | 0.95 | 0.81 | 0.67 | 5.28 | 0.31 | 4.52 | 13.39 |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.45 | 0.28 | 1.48 | 0.28 | 2.43 | 0.29 | 0.48 | 0.37 | 5.25 | 0.31 | 1.58 | 12.80 |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.88 | 0.42 | 1.48 | 0.47 | 4.17 | 0.40 | 0.62 | 0.49 | 5.26 | 0.30 | 2.30 | 12.89 |
| wine | 1.32 | 2.61 | 2.03 | 15.66 | error | error | 1.58 | 1.11 | 3.72 | 1.08 | timeout | 24.09 |
| tc/tc_d1000_parsize250000_cyc | 20.07 | 9.70 | 35.44 | 28.46 | 72.48 | error | 6.16 | 3.61 | timeout | 7.16 | timeout | error |
| tc_bf/tc_d1000_parsize250000_cyc | 0.88 | 0.21 | 35.37 | 4.52 | 13.07 | 0.97 | 6.14 | 3.66 | timeout | 7.14 | 8.56 | error |
| tc_fb/tc_d1000_parsize250000_cyc | 0.91 | 0.25 | 35.26 | 9.44 | 69.34 | 1.02 | 0.10 | 0.09 | timeout | 7.14 | 9.43 | error |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 1.88 | 1.66 | 7.91 | 2.34 | 10.49 | 2.39 | 2.09 | 1.81 | 12.05 | 1.00 | 17.36 | 48.30 |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 1.43 | 0.98 | 7.91 | 1.44 | 5.73 | 0.89 | 1.89 | 1.61 | 11.88 | 0.98 | 3.04 | 44.19 |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 1.97 | 1.16 | 7.94 | 1.62 | 9.01 | 1.20 | 1.91 | 1.64 | 12.02 | 0.99 | 3.46 | 43.80 |
| tc/tc_d1000_parsize250000_nocyc | 7.08 | 5.46 | 17.99 | 10.52 | 25.78 | 14.01 | 2.12 | 1.38 | 29.06 | 1.97 | 45.52 | error |
| tc_bf/tc_d1000_parsize250000_nocyc | 1.65 | 0.21 | 17.79 | 5.33 | 13.07 | 0.98 | 2.07 | 1.37 | 28.89 | 1.96 | 6.80 | timeout |
| tc_fb/tc_d1000_parsize250000_nocyc | 1.61 | 0.26 | 18.03 | 10.96 | 59.12 | 1.01 | 0.09 | 0.08 | 29.42 | 1.96 | 7.48 | timeout |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.65 | 0.54 | 1.36 | 0.47 | 3.62 | 0.60 | 0.56 | 0.49 | 2.02 | 0.51 | 5.55 | 11.62 |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.08 | 0.06 | 1.40 | 0.12 | 1.19 | 0.05 | 0.06 | 0.05 | 1.91 | 0.49 | 0.80 | 9.38 |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.61 | 0.28 | 1.36 | 0.33 | 3.53 | 0.23 | 0.40 | 0.34 | 1.90 | 0.49 | 2.23 | 9.39 |
| tc/tc_d1000_parsize500000_cyc | 53.28 | 28.70 | 114.26 | 62.18 | timeout | error | 13.13 | 7.68 | timeout | 13.94 | timeout | error |
| tc_bf/tc_d1000_parsize500000_cyc | 8.44 | 0.39 | 115.38 | 9.36 | 26.13 | 1.91 | 13.13 | 7.89 | timeout | 13.90 | 34.56 | error |
| tc_fb/tc_d1000_parsize500000_cyc | 8.38 | 0.47 | 114.24 | 19.99 | timeout | 2.09 | 0.21 | 0.19 | timeout | 13.89 | 39.03 | error |
| sg/sg_d500_parsize10000_sibsize2000_cyc | 4.00 | 2.80 | 9.45 | 5.48 | 27.42 | 6.00 | 4.05 | 3.31 | 72.17 | 0.55 | 18.07 | error |
| sg_bf/sg_d500_parsize10000_sibsize2000_cyc | 3.31 | 2.39 | 9.34 | 3.99 | 14.29 | 2.43 | 3.12 | 2.25 | 72.16 | 0.55 | 5.63 | error |
| sg_fb/sg_d500_parsize10000_sibsize2000_cyc | 4.11 | 2.58 | 9.32 | 4.37 | 17.94 | 2.46 | 3.13 | 2.30 | 72.08 | 0.55 | 6.12 | error |
| tc/tc_d1000_parsize500000_nocyc | 27.64 | 14.94 | 49.74 | 23.73 | 52.91 | 38.83 | 3.12 | 1.86 | 62.85 | 3.16 | 84.14 | error |
| tc_bf/tc_d1000_parsize500000_nocyc | 16.95 | 0.39 | 49.69 | 11.81 | 26.16 | 1.96 | 3.13 | 1.91 | 62.60 | 3.17 | 23.77 | error |
| tc_fb/tc_d1000_parsize500000_nocyc | 15.95 | 0.50 | 49.88 | 25.24 | timeout | 2.12 | 0.16 | 0.15 | 62.89 | 3.15 | 29.33 | error |
| sg/sg_d500_parsize10000_sibsize2000_nocyc | 3.67 | 2.48 | 7.82 | 3.02 | 22.89 | 4.94 | 3.30 | 2.62 | 48.84 | 0.59 | 15.96 | error |
| sg_bf/sg_d500_parsize10000_sibsize2000_nocyc | 2.39 | 1.53 | 7.85 | 1.25 | 9.88 | 1.58 | 2.26 | 1.64 | 48.81 | 0.59 | 4.10 | error |
| sg_fb/sg_d500_parsize10000_sibsize2000_nocyc | 4.31 | 2.04 | 7.83 | 2.06 | 14.97 | 2.04 | 2.76 | 2.05 | 48.85 | 0.59 | 5.65 | timeout |
| tc/tc_d2000_parsize500000_cyc | 93.79 | 44.41 | timeout | timeout | timeout | error | 22.61 | 13.46 | error | 33.20 | timeout | error |
| tc_bf/tc_d2000_parsize500000_cyc | 3.96 | 0.41 | timeout | 9.33 | 26.27 | 1.95 | 22.92 | 13.38 | error | 33.00 | 12.64 | error |
| tc_fb/tc_d2000_parsize500000_cyc | 3.85 | 0.49 | timeout | 19.56 | timeout | 2.08 | 0.22 | 0.20 | error | 33.05 | 15.02 | error |
| sg/sg_d1000_parsize10000_sibsize2000_cyc | 5.33 | 4.22 | 25.25 | 7.29 | 33.13 | 7.55 | 6.56 | 5.60 | 67.00 | 1.51 | 43.18 | error |
| sg_bf/sg_d1000_parsize10000_sibsize2000_cyc | 4.25 | 3.14 | 25.48 | 4.77 | 17.28 | 2.80 | 5.93 | 4.84 | 66.80 | 1.50 | 6.96 | error |
| sg_fb/sg_d1000_parsize10000_sibsize2000_cyc | 5.66 | 3.45 | 25.49 | 5.27 | 23.86 | 3.33 | 5.95 | 4.90 | 66.82 | 1.50 | 8.15 | error |
| tc/tc_d2000_parsize500000_nocyc | 60.96 | 44.88 | 92.09 | 55.86 | 91.54 | 61.62 | 8.35 | 5.41 | timeout | 9.67 | timeout | error |
| tc_bf/tc_d2000_parsize500000_nocyc | 8.73 | 0.40 | 91.86 | 11.08 | 26.18 | 1.98 | 8.25 | 5.38 | timeout | 9.61 | 27.17 | error |
| tc_fb/tc_d2000_parsize500000_nocyc | 8.20 | 0.51 | 94.26 | 23.02 | timeout | 2.12 | 0.19 | 0.17 | timeout | 9.63 | 34.66 | error |
| sg/sg_d1000_parsize10000_sibsize2000_nocyc | 3.41 | 3.21 | 10.39 | 2.70 | 18.90 | 3.99 | 3.47 | 2.95 | 28.41 | 1.31 | 28.83 | 97.50 |
| sg_bf/sg_d1000_parsize10000_sibsize2000_nocyc | 1.39 | 0.88 | 10.34 | 0.82 | 6.71 | 0.88 | 1.82 | 1.50 | 28.42 | 1.29 | 3.00 | 94.22 |
| sg_fb/sg_d1000_parsize10000_sibsize2000_nocyc | 3.38 | 1.60 | 10.31 | 1.64 | 13.95 | 1.60 | 2.90 | 2.43 | 28.40 | 1.29 | 5.84 | 94.95 |
| tc/tc_d2000_parsize1000000_cyc | timeout | 101.08 | timeout | timeout | timeout | error | 53.18 | 32.87 | timeout | 63.89 | timeout | error |
| tc_bf/tc_d2000_parsize1000000_cyc | 34.67 | 0.77 | timeout | 19.14 | 52.81 | 3.85 | 53.55 | 33.11 | timeout | 64.01 | 88.84 | error |
| tc_fb/tc_d2000_parsize1000000_cyc | 34.08 | 0.97 | timeout | 62.73 | timeout | 4.17 | 0.46 | 0.45 | timeout | 63.77 | 89.21 | error |
| sg/sg_d500_parsize20000_sibsize4000_cyc | 14.64 | 10.16 | 36.06 | 14.28 | 109.11 | 23.12 | 12.36 | 9.17 | timeout | 0.91 | 61.70 | error |
| sg_bf/sg_d500_parsize20000_sibsize4000_cyc | 11.84 | 8.93 | 36.12 | 8.91 | 54.50 | 9.25 | 10.01 | 6.55 | timeout | 0.91 | 17.84 | error |
| sg_fb/sg_d500_parsize20000_sibsize4000_cyc | 14.55 | 9.39 | 36.11 | 10.22 | 62.62 | 9.42 | 10.06 | 6.66 | timeout | 0.91 | 20.74 | error |
| tc/tc_d2000_parsize1000000_nocyc | timeout | 102.76 | timeout | timeout | timeout | timeout | 17.22 | 11.28 | timeout | 16.93 | timeout | error |
| tc_bf/tc_d2000_parsize1000000_nocyc | 64.47 | 0.77 | timeout | 23.98 | 52.76 | 3.93 | 17.23 | 11.39 | timeout | 16.89 | timeout | error |
| tc_fb/tc_d2000_parsize1000000_nocyc | 62.63 | 1.01 | timeout | 88.62 | timeout | 4.25 | 0.37 | 0.38 | timeout | 16.97 | timeout | error |
| sg/sg_d500_parsize20000_sibsize4000_nocyc | 14.33 | 9.94 | 33.43 | 12.08 | 99.09 | 20.43 | 10.84 | 7.99 | timeout | 1.00 | 56.78 | error |
| sg_bf/sg_d500_parsize20000_sibsize4000_nocyc | 11.42 | 7.61 | 33.66 | 5.81 | 47.64 | 7.72 | 9.37 | 6.43 | timeout | 0.99 | 15.27 | error |
| sg_fb/sg_d500_parsize20000_sibsize4000_nocyc | 16.68 | 8.06 | 33.49 | 7.93 | 56.80 | 8.31 | 9.70 | 6.75 | timeout | 0.99 | 17.84 | error |

## large-joins

| case | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| join_a/d1000_relsize10000_cyc | 2.74 | 1.29 | 7.71 | 2.72 | 6.78 | 3.29 | 3.09 | 2.72 | 25.40 | 1.89 | 79.13 | timeout |
| join_b1/d1000_relsize10000_cyc | 0.18 | 0.14 | 0.44 | 0.42 | 1.78 | 0.22 | 0.11 | 0.09 | 0.47 | 0.09 | 2.18 | 6.06 |
| join_b2/d1000_relsize10000_cyc | 0.08 | 0.08 | 0.07 | 0.19 | 1.11 | 0.09 | 0.02 | 0.01 | 0.06 | 0.01 | 0.66 | 1.79 |
| join_bf_a/d1000_relsize10000_cyc | 0.07 | 0.08 | 7.67 | 0.96 | 2.68 | 0.20 | 3.06 | 2.67 | 24.64 | 1.90 | 0.64 | timeout |
| join_bf_b1/d1000_relsize10000_cyc | 0.07 | 0.07 | 0.44 | 0.44 | 1.64 | 0.12 | 0.09 | 0.08 | 0.36 | 0.08 | 0.42 | 3.85 |
| join_bf_b2/d1000_relsize10000_cyc | 0.07 | 0.07 | 0.07 | 0.24 | 1.10 | 0.08 | 0.02 | 0.01 | 0.04 | 0.01 | 0.34 | 1.51 |
| join_fb_a/d1000_relsize10000_cyc | 0.18 | 0.16 | 7.71 | 0.97 | 2.89 | 0.34 | 3.46 | 3.39 | 25.11 | 1.87 | 2.76 | timeout |
| join_fb_b1/d1000_relsize10000_cyc | 0.09 | 0.08 | 0.43 | 0.41 | 1.67 | 0.13 | 0.12 | 0.10 | 0.35 | 0.08 | 0.74 | 3.82 |
| join_fb_b2/d1000_relsize10000_cyc | 0.07 | 0.07 | 0.06 | 0.18 | 1.10 | 0.08 | 0.02 | 0.02 | 0.04 | 0.01 | 0.38 | 1.54 |
| join2 | 0.64 | 0.65 | 6.58 | 1.04 | 1.03 | 0.99 | 0.28 | 0.22 | 3.56 | 0.67 | error | 36.45 |
| dblp | 3.64 | 3.26 | 7.80 | timeout | timeout | error | 1.24 | 1.24 | 1.50 | 0.56 | 3.85 | 6.78 |
| mondial | 0.24 | 0.12 | 0.31 | 4.06 | 8.50 | 0.33 | 0.06 | 0.05 | 0.14 | 0.04 | 2.12 | 1.97 |
| join_a/d1000_relsize50000_cyc | 51.93 | 17.46 | 88.05 | 18.89 | 64.56 | 98.10 | 30.80 | 24.40 | error | 20.40 | timeout | timeout |
| join_b1/d1000_relsize50000_cyc | 2.23 | 1.60 | 15.02 | 4.30 | 12.05 | 3.74 | 2.38 | 2.03 | 8.09 | 1.31 | 39.25 | timeout |
| join_b2/d1000_relsize50000_cyc | 0.58 | 0.39 | 1.01 | 1.52 | 5.78 | 0.62 | 0.21 | 0.18 | 1.00 | 0.15 | 5.16 | 11.61 |
| join_bf_a/d1000_relsize50000_cyc | 0.31 | 0.30 | 88.08 | 4.71 | 13.21 | 1.07 | 30.83 | 24.30 | error | 20.41 | 2.14 | timeout |
| join_bf_b1/d1000_relsize50000_cyc | 0.20 | 0.20 | 15.03 | 2.60 | 7.88 | 0.60 | 2.34 | 2.03 | 7.99 | 1.30 | 1.06 | 106.18 |
| join_bf_b2/d1000_relsize50000_cyc | 0.19 | 0.19 | 1.01 | 1.89 | 5.24 | 0.40 | 0.18 | 0.15 | 0.83 | 0.13 | 0.86 | 6.90 |
| join_fb_a/d1000_relsize50000_cyc | 2.12 | 1.60 | 87.77 | 6.44 | 17.41 | 4.54 | 31.61 | 28.95 | error | 20.92 | 40.91 | timeout |
| join_fb_b1/d1000_relsize50000_cyc | 0.95 | 0.43 | 14.96 | 2.59 | 8.94 | 0.91 | 2.62 | 2.45 | 7.99 | 1.30 | 5.09 | 106.06 |
| join_fb_b2/d1000_relsize50000_cyc | 0.22 | 0.19 | 1.02 | 1.31 | 5.27 | 0.40 | 0.23 | 0.22 | 0.83 | 0.13 | 0.91 | 6.88 |
| join_a/d1000_relsize250000_cyc | 80.04 | 32.23 | timeout | 48.60 | timeout | timeout | 42.83 | 33.74 | error | 28.45 | timeout | error |
| join_b1/d1000_relsize250000_cyc | 22.70 | 13.88 | 103.67 | 20.55 | 105.23 | 19.75 | 11.79 | 9.62 | 68.35 | 6.83 | timeout | error |
| join_b2/d1000_relsize250000_cyc | 12.72 | 6.16 | 20.07 | 11.82 | 43.97 | 12.25 | 2.56 | 2.15 | 30.52 | 1.55 | 86.35 | error |
| join_bf_a/d1000_relsize250000_cyc | 4.58 | 2.71 | timeout | 28.92 | 91.97 | 6.24 | 42.73 | 33.72 | error | 29.25 | 39.16 | error |
| join_bf_b1/d1000_relsize250000_cyc | 2.34 | 0.84 | 103.65 | 17.51 | 39.38 | 2.82 | 11.76 | 9.69 | 68.62 | 6.85 | 19.31 | error |
| join_bf_b2/d1000_relsize250000_cyc | 2.37 | 0.81 | 20.02 | 9.09 | 26.07 | 1.90 | 2.53 | 2.13 | 30.47 | 1.52 | 10.32 | error |
| join_fb_a/d1000_relsize250000_cyc | 22.12 | 13.88 | timeout | 33.39 | timeout | 25.32 | 43.99 | 39.01 | error | 29.17 | timeout | error |
| join_fb_b1/d1000_relsize250000_cyc | 17.08 | 5.93 | 103.56 | 17.86 | 75.16 | 13.32 | 12.34 | 11.28 | 68.36 | 6.91 | 96.26 | error |
| join_fb_b2/d1000_relsize250000_cyc | 3.59 | 0.84 | 20.06 | 7.49 | 30.45 | 1.92 | 2.76 | 2.56 | 30.72 | 1.52 | 11.79 | error |

## stratified-negation

| case | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| sg/sg_d500_parsize5000_sibsize1000 | 1.40 | 1.22 | 5.14 | 2.10 | 61.50 | timeout | 1.60 | 1.37 | 12.99 | 0.54 | - | 30.50 |
| win/win_upper50000 | 0.14 | 0.17 | 0.27 | 2.28 | 5.76 | 0.43 | - | - | - | - | - | - |
| sg/sg_d1000_parsize5000_sibsize1000 | 2.64 | 3.60 | 13.79 | 4.16 | timeout | 2.95 | 2.49 | 2.15 | 13.63 | 1.53 | - | 89.31 |
| win/win_upper100000 | 0.28 | 0.34 | 0.66 | 4.80 | 11.65 | 0.88 | - | - | - | - | - | - |
| sg/sg_d500_parsize10000_sibsize2000 | 4.19 | 3.21 | 16.70 | 4.98 | timeout | 6.34 | 4.33 | 3.53 | 73.72 | 0.79 | - | error |
| win/win_upper250000 | 0.73 | 0.88 | 1.93 | 9.22 | 30.29 | 2.27 | - | - | - | - | - | - |
| sg/sg_d1000_parsize10000_sibsize2000 | 6.34 | 6.55 | 39.73 | 10.04 | timeout | error | 7.13 | 6.01 | 66.46 | 2.21 | - | error |
| win/win_upper500000 | 1.52 | 1.89 | 4.33 | 18.87 | 63.63 | 4.54 | - | - | - | - | - | - |
| sg/sg_d500_parsize20000_sibsize4000 | 14.51 | 10.66 | 57.20 | 16.32 | timeout | timeout | 12.53 | 9.23 | timeout | 1.27 | - | error |
| win/win_upper1000000 | 3.15 | 3.97 | 9.40 | 37.91 | timeout | 9.05 | - | - | - | - | - | - |
