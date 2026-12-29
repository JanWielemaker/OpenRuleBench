# More engines on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-133-gabefe109b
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
- Load at start: 1.6
- Data seed: 1

CPU seconds (median) for the whole run: start, read (and compile) the rules and data and compute all answers. `!`: the answers differ from those of SWI-Prolog, `?`: the answers could not be checked, `-`: the engine does not support the program.

## Summary

Geometric mean of the time relative to XSB, over the cases both completed.

| engine | cases | completed | time/XSB | answers differ |
|---|--:|--:|--:|--:|
| xsb | 101 | 91 | 1.00 | 0 |
| swi | 101 | 95 | 0.59 | 0 |
| clingo | 101 | 89 | 3.97 | 0 |
| picat | 101 | 91 | 1.84 | 0 |
| ciao | 101 | 75 | 2.06 | 0 |
| yap | 101 | 79 | 0.91 | 0 |
| souffle | 96 | 95 | 1.02 | 0 |
| souffle-c | 96 | 95 | 0.82 | 0 |
| nemo | 96 | 65 | 7.25 | 0 |
| flowlog | 96 | 96 | 0.47 | 0 |
| jena | 91 | 74 | 3.69 | 0 |
| drools | 96 | 35 | 29.49 | 0 |

## recursion

| case | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| tc/tc_d1000_parsize50000_cyc | 3.66 | 2.58 | 8.79 | 6.55 | 10.94 | timeout | 1.25 | 0.77 | 24.62 | 1.74 | 56.01 | timeout |
| tc_bf/tc_d1000_parsize50000_cyc | 1.68 | 1.19 | 8.78 | 3.12 | 5.55 | timeout | 1.23 | 0.74 | 24.66 | 1.71 | 3.19 | timeout |
| tc_fb/tc_d1000_parsize50000_cyc | 0.08 | 0.07 | 8.77 | 2.22 | 2.45 | 0.21 | 2.67 | 2.52 | 24.57 | 1.71 | 0.94 | timeout |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 1.21 | 0.86 | 2.63 | 1.53 | 7.04 | 1.65 | 1.47 | 1.26 | 12.41 | 0.38 | 6.37 | 23.00 |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.99 | 0.80 | 2.63 | 1.12 | 3.47 | 0.68 | 1.47 | 1.24 | 12.34 | 0.38 | 2.42 | 21.81 |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 1.28 | 0.91 | 2.62 | 1.23 | 4.97 | 0.72 | 2.15 | 2.04 | 12.39 | 0.38 | 2.92 | 21.96 |
| tc/tc_d1000_parsize50000_nocyc | 1.02 | 0.90 | 2.67 | 1.96 | 2.29 | 1.36 | 0.50 | 0.34 | 4.52 | 0.61 | 11.89 | 21.39 |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.43 | 0.32 | 2.66 | 1.32 | 0.73 | 0.54 | 0.49 | 0.33 | 4.39 | 0.60 | 2.00 | 19.98 |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.10 | 0.07 | 2.66 | 2.40 | 0.20 | 0.21 | 0.86 | 0.80 | 4.42 | 0.60 | 0.99 | 19.59 |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.78 | 0.57 | 1.48 | 0.62 | 4.08 | 0.95 | 0.81 | 0.67 | 5.28 | 0.31 | 4.52 | 13.39 |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.45 | 0.31 | 1.48 | 0.28 | 1.42 | 0.29 | 0.80 | 0.67 | 5.25 | 0.31 | 1.58 | 12.80 |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.88 | 0.47 | 1.48 | 0.47 | 2.90 | 0.40 | 1.16 | 1.10 | 5.26 | 0.30 | 2.30 | 12.89 |
| wine | 1.32 | 2.83 | 2.03 | 15.66 | error | error | 1.58 | 1.11 | 3.72 | 1.08 | timeout | 24.09 |
| tc/tc_d1000_parsize250000_cyc | 20.07 | 9.48 | 35.44 | 28.46 | 58.81 | error | 6.16 | 3.61 | timeout | 7.16 | timeout | error |
| tc_bf/tc_d1000_parsize250000_cyc | 8.88 | 4.69 | 35.37 | 11.10 | 29.52 | error | 6.05 | 3.56 | timeout | 7.14 | 18.45 | error |
| tc_fb/tc_d1000_parsize250000_cyc | 0.91 | 0.24 | 35.26 | 9.44 | 10.43 | 1.02 | 11.99 | 11.11 | timeout | 7.14 | 9.43 | error |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 1.88 | 1.86 | 7.91 | 2.34 | 9.52 | 2.39 | 2.09 | 1.81 | 12.05 | 1.00 | 17.36 | 48.30 |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 1.43 | 1.37 | 7.91 | 1.44 | 4.71 | 0.89 | 2.04 | 1.76 | 11.88 | 0.98 | 3.04 | 44.19 |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 1.97 | 1.60 | 7.94 | 1.62 | 7.83 | 1.20 | 3.27 | 3.04 | 12.02 | 0.99 | 3.46 | 43.80 |
| tc/tc_d1000_parsize250000_nocyc | 7.08 | 5.09 | 17.99 | 10.52 | 12.80 | 14.01 | 2.12 | 1.38 | 29.06 | 1.97 | 45.52 | error |
| tc_bf/tc_d1000_parsize250000_nocyc | 3.59 | 1.60 | 17.79 | 6.87 | 3.99 | 4.38 | 2.10 | 1.35 | 28.89 | 1.96 | 12.10 | timeout |
| tc_fb/tc_d1000_parsize250000_nocyc | 1.61 | 0.29 | 18.03 | 10.96 | 0.89 | 1.01 | 3.38 | 3.05 | 29.42 | 1.96 | 7.48 | timeout |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.65 | 0.62 | 1.36 | 0.47 | 2.62 | 0.60 | 0.56 | 0.49 | 2.02 | 0.51 | 5.55 | 11.62 |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.08 | 0.07 | 1.40 | 0.12 | 0.17 | 0.05 | 0.55 | 0.47 | 1.91 | 0.49 | 0.80 | 9.38 |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.61 | 0.32 | 1.36 | 0.33 | 2.26 | 0.23 | 0.79 | 0.74 | 1.90 | 0.49 | 2.23 | 9.39 |
| tc/tc_d1000_parsize500000_cyc | 53.28 | 29.07 | 114.26 | 62.18 | timeout | error | 13.13 | 7.68 | timeout | 13.94 | timeout | error |
| tc_bf/tc_d1000_parsize500000_cyc | 25.43 | 9.11 | 115.38 | 23.65 | 59.56 | error | 13.21 | 7.64 | timeout | 13.90 | 57.16 | error |
| tc_fb/tc_d1000_parsize500000_cyc | 8.38 | 0.47 | 114.24 | 19.99 | timeout | 2.09 | 24.31 | 22.29 | timeout | 13.89 | 39.03 | error |
| sg/sg_d500_parsize10000_sibsize2000_cyc | 4.00 | 2.85 | 9.45 | 5.48 | 25.32 | 6.00 | 4.05 | 3.31 | 72.17 | 0.55 | 18.07 | error |
| sg_bf/sg_d500_parsize10000_sibsize2000_cyc | 3.31 | 2.40 | 9.34 | 3.99 | 12.27 | 2.43 | 4.06 | 3.29 | 72.16 | 0.55 | 5.63 | error |
| sg_fb/sg_d500_parsize10000_sibsize2000_cyc | 4.11 | 2.60 | 9.32 | 4.37 | 15.42 | 2.46 | 5.87 | 5.77 | 72.08 | 0.55 | 6.12 | error |
| tc/tc_d1000_parsize500000_nocyc | 27.64 | 14.43 | 49.74 | 23.73 | 26.66 | 38.83 | 3.12 | 1.86 | 62.85 | 3.16 | 84.14 | error |
| tc_bf/tc_d1000_parsize500000_nocyc | 20.47 | 3.23 | 49.69 | 15.79 | 8.16 | 8.88 | 3.16 | 1.83 | 62.60 | 3.17 | 30.19 | error |
| tc_fb/tc_d1000_parsize500000_nocyc | 15.95 | 0.59 | 49.88 | 25.24 | timeout | 2.12 | 5.27 | 4.61 | 62.89 | 3.15 | 29.33 | error |
| sg/sg_d500_parsize10000_sibsize2000_nocyc | 3.67 | 2.79 | 7.82 | 3.02 | 20.80 | 4.94 | 3.30 | 2.62 | 48.84 | 0.59 | 15.96 | error |
| sg_bf/sg_d500_parsize10000_sibsize2000_nocyc | 2.39 | 1.88 | 7.85 | 1.25 | 7.82 | 1.58 | 3.30 | 2.62 | 48.81 | 0.59 | 4.10 | error |
| sg_fb/sg_d500_parsize10000_sibsize2000_nocyc | 4.31 | 2.49 | 7.83 | 2.06 | 12.41 | 2.04 | 5.06 | 5.00 | 48.85 | 0.59 | 5.65 | timeout |
| tc/tc_d2000_parsize500000_cyc | 93.79 | 43.66 | timeout | timeout | timeout | error | 22.61 | 13.46 | error | 33.20 | timeout | error |
| tc_bf/tc_d2000_parsize500000_cyc | 46.95 | 19.64 | timeout | 34.08 | timeout | error | 22.70 | 13.24 | error | 33.00 | 53.09 | error |
| tc_fb/tc_d2000_parsize500000_cyc | 3.85 | 0.48 | timeout | 19.56 | timeout | 2.08 | 84.35 | 80.78 | error | 33.05 | 15.02 | error |
| sg/sg_d1000_parsize10000_sibsize2000_cyc | 5.33 | 4.75 | 25.25 | 7.29 | 30.98 | 7.55 | 6.56 | 5.60 | 67.00 | 1.51 | 43.18 | error |
| sg_bf/sg_d1000_parsize10000_sibsize2000_cyc | 4.25 | 3.43 | 25.48 | 4.77 | 15.25 | 2.80 | 6.51 | 5.50 | 66.80 | 1.50 | 6.96 | error |
| sg_fb/sg_d1000_parsize10000_sibsize2000_cyc | 5.66 | 3.83 | 25.49 | 5.27 | 21.28 | 3.33 | 10.35 | 9.83 | 66.82 | 1.50 | 8.15 | error |
| tc/tc_d2000_parsize500000_nocyc | 60.96 | 43.99 | 92.09 | 55.86 | 65.83 | 61.62 | 8.35 | 5.41 | timeout | 9.67 | timeout | error |
| tc_bf/tc_d2000_parsize500000_nocyc | 17.14 | 6.18 | 91.86 | 17.00 | 16.09 | 26.25 | 8.31 | 5.32 | timeout | 9.61 | 45.51 | error |
| tc_fb/tc_d2000_parsize500000_nocyc | 8.20 | 0.59 | 94.26 | 23.02 | timeout | 2.12 | 17.61 | 16.93 | timeout | 9.63 | 34.66 | error |
| sg/sg_d1000_parsize10000_sibsize2000_nocyc | 3.41 | 3.42 | 10.39 | 2.70 | 16.85 | 3.99 | 3.47 | 2.95 | 28.41 | 1.31 | 28.83 | 97.50 |
| sg_bf/sg_d1000_parsize10000_sibsize2000_nocyc | 1.39 | 1.06 | 10.34 | 0.82 | 4.69 | 0.88 | 3.44 | 2.92 | 28.42 | 1.29 | 3.00 | 94.22 |
| sg_fb/sg_d1000_parsize10000_sibsize2000_nocyc | 3.38 | 1.93 | 10.31 | 1.64 | 11.48 | 1.60 | 5.32 | 4.99 | 28.40 | 1.29 | 5.84 | 94.95 |
| tc/tc_d2000_parsize1000000_cyc | timeout | 100.66 | timeout | timeout | timeout | error | 53.18 | 32.87 | timeout | 63.89 | timeout | error |
| tc_bf/tc_d2000_parsize1000000_cyc | timeout | 36.44 | timeout | 70.22 | timeout | error | 53.18 | 32.60 | timeout | 64.01 | timeout | error |
| tc_fb/tc_d2000_parsize1000000_cyc | 34.08 | 0.96 | timeout | 62.73 | timeout | 4.17 | timeout | timeout | timeout | 63.77 | 89.21 | error |
| sg/sg_d500_parsize20000_sibsize4000_cyc | 14.64 | 10.11 | 36.06 | 14.28 | 105.57 | 23.12 | 12.36 | 9.17 | timeout | 0.91 | 61.70 | error |
| sg_bf/sg_d500_parsize20000_sibsize4000_cyc | 11.84 | 8.13 | 36.12 | 8.91 | 50.44 | 9.25 | 12.26 | 9.17 | timeout | 0.91 | 17.84 | error |
| sg_fb/sg_d500_parsize20000_sibsize4000_cyc | 14.55 | 8.71 | 36.11 | 10.22 | 57.06 | 9.42 | 18.13 | 17.38 | timeout | 0.91 | 20.74 | error |
| tc/tc_d2000_parsize1000000_nocyc | timeout | 101.02 | timeout | timeout | timeout | timeout | 17.22 | 11.28 | timeout | 16.93 | timeout | error |
| tc_bf/tc_d2000_parsize1000000_nocyc | 83.47 | 12.43 | timeout | 37.20 | 32.75 | 69.18 | 17.30 | 11.13 | timeout | 16.89 | timeout | error |
| tc_fb/tc_d2000_parsize1000000_nocyc | 62.63 | 1.23 | timeout | 88.62 | timeout | 4.25 | 34.52 | 33.39 | timeout | 16.97 | timeout | error |
| sg/sg_d500_parsize20000_sibsize4000_nocyc | 14.33 | 12.22 | 33.43 | 12.08 | 94.65 | 20.43 | 10.84 | 7.99 | timeout | 1.00 | 56.78 | error |
| sg_bf/sg_d500_parsize20000_sibsize4000_nocyc | 11.42 | 10.49 | 33.66 | 5.81 | 43.41 | 7.72 | 10.85 | 7.96 | timeout | 0.99 | 15.27 | error |
| sg_fb/sg_d500_parsize20000_sibsize4000_nocyc | 16.68 | 11.24 | 33.49 | 7.93 | 50.85 | 8.31 | 16.98 | 17.37 | timeout | 0.99 | 17.84 | error |

## large-joins

| case | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| join_a/d1000_relsize10000_cyc | 5.26 | 4.00 | 7.71 | 3.43 | 5.41 | 4.38 | 3.09 | 2.72 | 25.40 | 1.89 | 47.16 | timeout |
| join_b1/d1000_relsize10000_cyc | 0.20 | 0.18 | 0.44 | 0.41 | 0.20 | 0.20 | 0.11 | 0.09 | 0.47 | 0.09 | 2.07 | 6.06 |
| join_b2/d1000_relsize10000_cyc | 0.08 | 0.08 | 0.07 | 0.18 | 0.06 | 0.09 | 0.02 | 0.01 | 0.06 | 0.01 | 0.57 | 1.79 |
| join_bf_a/d1000_relsize10000_cyc | 0.07 | 0.07 | 7.67 | 0.92 | 0.07 | 0.20 | 3.06 | 2.67 | 24.64 | 1.90 | 0.55 | timeout |
| join_bf_b1/d1000_relsize10000_cyc | 0.07 | 0.07 | 0.44 | 0.42 | 0.05 | 0.12 | 0.09 | 0.08 | 0.36 | 0.08 | 0.39 | 3.85 |
| join_bf_b2/d1000_relsize10000_cyc | 0.07 | 0.07 | 0.07 | 0.24 | 0.05 | 0.08 | 0.02 | 0.01 | 0.04 | 0.01 | 0.34 | 1.51 |
| join_fb_a/d1000_relsize10000_cyc | 1.73 | 0.57 | 7.71 | 1.30 | 1.20 | 0.47 | 3.46 | 3.39 | 25.11 | 1.87 | 2.31 | timeout |
| join_fb_b1/d1000_relsize10000_cyc | 0.08 | 0.07 | 0.43 | 0.34 | 0.07 | 0.12 | 0.12 | 0.10 | 0.35 | 0.08 | 0.56 | 3.82 |
| join_fb_b2/d1000_relsize10000_cyc | 0.07 | 0.07 | 0.06 | 0.18 | 0.05 | 0.08 | 0.02 | 0.02 | 0.04 | 0.01 | 0.39 | 1.54 |
| join2 | 0.64 | 0.64 | 6.58 | 1.04 | 1.02 | 0.99 | 0.28 | 0.22 | 3.56 | 0.67 | error | 36.45 |
| dblp | 3.64 | 3.28 | 7.80 | timeout | timeout | error | 1.24 | 1.24 | 1.50 | 0.56 | 3.85 | 6.78 |
| mondial | 0.24 | 0.12 | 0.31 | 4.06 | 0.14 | 0.33 | 0.06 | 0.05 | 0.14 | 0.04 | 2.12 | 1.97 |
| join_a/d1000_relsize50000_cyc | timeout | timeout | 88.05? | timeout | timeout | timeout | 30.80? | 24.40? | error | 20.40? | timeout | timeout |
| join_b1/d1000_relsize50000_cyc | 6.99 | 5.27 | 15.02 | 6.73 | 9.12 | 6.83 | 2.38 | 2.03 | 8.09 | 1.31 | 78.26 | timeout |
| join_b2/d1000_relsize50000_cyc | 0.58 | 0.41 | 1.01 | 1.53 | 0.61 | 0.62 | 0.21 | 0.18 | 1.00 | 0.15 | 5.19 | 11.61 |
| join_bf_a/d1000_relsize50000_cyc | 10.08 | 8.67 | 88.08 | 9.18 | 11.89 | 8.45 | 30.83 | 24.30 | error | 20.41 | 17.96 | timeout |
| join_bf_b1/d1000_relsize50000_cyc | 0.20 | 0.20 | 15.03 | 2.61 | 0.12 | 0.59 | 2.34 | 2.03 | 7.99 | 1.30 | 1.10 | 106.18 |
| join_bf_b2/d1000_relsize50000_cyc | 0.19 | 0.19 | 1.01 | 1.90 | 0.08 | 0.40 | 0.18 | 0.15 | 0.83 | 0.13 | 0.85 | 6.90 |
| join_fb_a/d1000_relsize50000_cyc | timeout | timeout | 87.77? | timeout | timeout | timeout | 31.61? | 28.95? | error | 20.92? | timeout | timeout |
| join_fb_b1/d1000_relsize50000_cyc | 1.33 | 0.32 | 14.96 | 2.62 | 1.81 | 0.65 | 2.62 | 2.45 | 7.99 | 1.30 | 1.75 | 106.06 |
| join_fb_b2/d1000_relsize50000_cyc | 0.22 | 0.19 | 1.02 | 1.32 | 0.12 | 0.40 | 0.23 | 0.22 | 0.83 | 0.13 | 0.90 | 6.88 |
| join_a/d1000_relsize250000_cyc | timeout | timeout | timeout | timeout | timeout | timeout | 42.83? | 33.74? | error | 28.45? | timeout | error |
| join_b1/d1000_relsize250000_cyc | timeout | timeout | 103.67? | timeout | timeout | timeout | 11.79? | 9.62? | 68.35? | 6.83? | timeout | error |
| join_b2/d1000_relsize250000_cyc | 12.50 | 9.80 | 20.07 | 11.79 | 17.83 | 11.94 | 2.56 | 2.15 | 30.52 | 1.55 | 83.35 | error |
| join_bf_a/d1000_relsize250000_cyc | timeout | timeout | timeout | timeout | timeout | timeout | 42.73? | 33.72? | error | 29.25? | timeout | error |
| join_bf_b1/d1000_relsize250000_cyc | 2.90 | 2.23 | 103.65 | 17.97 | 3.02 | 3.23 | 11.76 | 9.69 | 68.62 | 6.85 | 21.52 | error |
| join_bf_b2/d1000_relsize250000_cyc | 2.35 | 0.81 | 20.02 | 9.16 | 0.26 | 1.97 | 2.53 | 2.13 | 30.47 | 1.52 | 10.85 | error |
| join_fb_a/d1000_relsize250000_cyc | timeout | timeout | timeout | timeout | timeout | timeout | 43.99? | 39.01? | error | 29.17? | timeout | error |
| join_fb_b1/d1000_relsize250000_cyc | timeout | 9.07 | 103.56 | 49.06 | timeout | 5.04 | 12.34 | 11.28 | 68.36 | 6.91 | 29.45 | error |
| join_fb_b2/d1000_relsize250000_cyc | 3.48 | 0.83 | 20.06 | 7.50 | 4.44 | 1.96 | 2.76 | 2.56 | 30.72 | 1.52 | 10.29 | error |

## stratified-negation

| case | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| sg/sg_d500_parsize5000_sibsize1000 | 1.40 | 1.39 | 5.14 | 2.10 | 60.17 | timeout | 1.60 | 1.37 | 12.99 | 0.54 | - | 30.50 |
| win/win_upper50000 | 0.14 | 0.23 | 0.27 | 2.28 | 0.20 | 0.43 | - | - | - | - | - | - |
| sg/sg_d1000_parsize5000_sibsize1000 | 2.64 | 4.15 | 13.79 | 4.16 | timeout | 2.95 | 2.49 | 2.15 | 13.63 | 1.53 | - | 89.31 |
| win/win_upper100000 | 0.28 | 0.49 | 0.66 | 4.80 | 0.40 | 0.88 | - | - | - | - | - | - |
| sg/sg_d500_parsize10000_sibsize2000 | 4.19 | 3.40 | 16.70 | 4.98 | timeout | 6.34 | 4.33 | 3.53 | 73.72 | 0.79 | - | error |
| win/win_upper250000 | 0.73 | 1.17 | 1.93 | 9.22 | 1.05 | 2.27 | - | - | - | - | - | - |
| sg/sg_d1000_parsize10000_sibsize2000 | 6.34 | 7.64 | 39.73 | 10.04 | timeout | error | 7.13 | 6.01 | 66.46 | 2.21 | - | error |
| win/win_upper500000 | 1.52 | 2.48 | 4.33 | 18.87 | 2.28 | 4.54 | - | - | - | - | - | - |
| sg/sg_d500_parsize20000_sibsize4000 | 14.51 | 10.58 | 57.20 | 16.32 | timeout | timeout | 12.53 | 9.23 | timeout | 1.27 | - | error |
| win/win_upper1000000 | 3.15 | 5.12 | 9.40 | 37.91 | timeout | 9.05 | - | - | - | - | - | - |
