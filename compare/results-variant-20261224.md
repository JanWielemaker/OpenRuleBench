# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-97-gb7bb88742, RelWithDebInfo build
- SWI-Prolog note: build of 11.1.2-97-gb7bb88742 plus the sources of 5994e1a52 (branch load-data: format(data), load_dyn/1, load_dync/1)
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Tabling: variant
- Runs: 3 per engine, 1 case(s) at a time, one core each, after screening 6 in parallel
- Limits: 120 s, 12 GB
- Load at start: 2.4
- Data seed: 1

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. It is the fairest number, as XSB creates indexes while loading and SWI-Prolog when they are first used by a query. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 25 | 25 | 0.82 | 1.21 | 0 | 0 | 0 |
| large-joins | 18 | 16 | 1.31 | 0.62 | 2 | 2 | 0 |
| stratified-negation | 2 | 2 | 0.90 | 0.90 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 43 compared cases: **0.98**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc/tc_d1000_parsize50000_cyc | 0.349 | 0.145 | 5.202 | 9.310 | 1.70 | 1.79 | 127 | 174 | same (1000000) |
| tc_bf/tc_d1000_parsize50000_cyc | 0.339 | 0.146 | 1.604 | 7.127 | 3.74 | 4.44 | 86 | 125 | same (1000) |
| tc_fb/tc_d1000_parsize50000_cyc | 0.347 | 0.146 | 0.004 | 0.023 | 0.48 | - | 23 | 33 | same (1000) |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 0.042 | 0.018 | 2.121 | 1.416 | 0.66 | 0.67 | 40 | 59 | same (250000) |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.040 | 0.018 | 0.957 | 0.716 | 0.73 | 0.75 | 31 | 43 | same (500) |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 0.041 | 0.018 | 1.256 | 0.816 | 0.64 | 0.65 | 31 | 50 | same (500) |
| tc/tc_d1000_parsize50000_nocyc | 0.359 | 0.144 | 0.873 | 1.197 | 1.08 | 1.37 | 68 | 86 | same (469825) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.358 | 0.145 | 0.323 | 0.276 | 0.62 | 0.85 | 41 | 47 | same (972) |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.363 | 0.144 | 0.004 | 0.024 | 0.45 | - | 23 | 33 | same (0) |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.042 | 0.018 | 1.199 | 0.715 | 0.59 | 0.60 | 35 | 43 | same (198760) |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.041 | 0.018 | 0.402 | 0.234 | 0.57 | 0.58 | 23 | 28 | same (455) |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.041 | 0.018 | 0.831 | 0.359 | 0.43 | 0.43 | 24 | 30 | same (448) |
| wine | 0.006 | 0.002 | 9.749 | 76.939 | 7.89 | 7.89 | 8287 | 11383 | same (89) |
| tc/tc_d1000_parsize250000_cyc | 2.387 | 0.715 | 27.421 | 51.111 | 1.74 | 1.86 | 212 | 246 | same (1000000) |
| tc_bf/tc_d1000_parsize250000_cyc | 2.385 | 0.719 | 8.085 | 40.509 | 3.93 | 5.01 | 167 | 200 | same (1000) |
| tc_fb/tc_d1000_parsize250000_cyc | 2.398 | 0.717 | 0.023 | 0.127 | 0.35 | 5.54 | 53 | 85 | same (1000) |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 0.038 | 0.018 | 3.252 | 2.393 | 0.73 | 0.74 | 113 | 150 | same (1000000) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 0.041 | 0.018 | 1.378 | 1.263 | 0.90 | 0.92 | 72 | 103 | same (1000) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.018 | 1.920 | 1.463 | 0.76 | 0.76 | 73 | 110 | same (1000) |
| tc/tc_d1000_parsize250000_nocyc | 3.064 | 0.719 | 6.056 | 7.866 | 0.95 | 1.30 | 101 | 128 | same (497620) |
| tc_bf/tc_d1000_parsize250000_nocyc | 3.040 | 0.726 | 2.033 | 1.476 | 0.44 | 0.73 | 73 | 83 | same (993) |
| tc_fb/tc_d1000_parsize250000_nocyc | 3.073 | 0.716 | 0.036 | 0.165 | 0.28 | 4.60 | 53 | 85 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.039 | 0.018 | 0.841 | 0.541 | 0.64 | 0.64 | 65 | 84 | same (532318) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.041 | 0.018 | 0.037 | 0.026 | 0.56 | 0.71 | 20 | 26 | same (781) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.042 | 0.018 | 0.555 | 0.240 | 0.43 | 0.43 | 35 | 46 | same (751) |

## large-joins

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.024 | 0.052 | 4.741 | 4.267 | 0.91 | 0.90 | 77 | 98 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.023 | 0.051 | 0.096 | 0.119 | 1.44 | 1.24 | 57 | 92 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.022 | 0.052 | 0.008 | 0.012 | 2.11 | - | 27 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.023 | 0.052 | 0.004 | 0.009 | 2.26 | - | 21 | 27 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.023 | 0.050 | 0.000 | 0.004 | 2.31 | - | 21 | 26 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.024 | 0.051 | 0.000 | 0.002 | 2.23 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.021 | 0.052 | 1.677 | 0.455 | 0.30 | 0.27 | 21 | 27 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.023 | 0.052 | 0.018 | 0.009 | 1.50 | - | 21 | 27 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.021 | 0.049 | 0.002 | 0.004 | 2.32 | - | 21 | 26 | same (92) |
| join_a/d1000_relsize50000_cyc | 0.141 | 0.268 | timeout | timeout | - | - | 72 | 96 | - |
| join_b1/d1000_relsize50000_cyc | 0.138 | 0.245 | 6.101 | 5.704 | 0.96 | 0.93 | 101 | 127 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.136 | 0.255 | 0.313 | 0.229 | 1.07 | 0.73 | 97 | 135 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.135 | 0.255 | 9.388 | 10.074 | 1.09 | 1.07 | 45 | 61 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.139 | 0.254 | 0.005 | 0.022 | 1.92 | - | 45 | 57 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.138 | 0.257 | 0.000 | 0.012 | 1.94 | - | 45 | 56 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.149 | 0.253 | timeout | timeout | - | - | 45 | 61 | - |
| join_fb_b1/d1000_relsize50000_cyc | 0.139 | 0.257 | 1.129 | 0.132 | 0.31 | 0.12 | 45 | 58 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.132 | 0.256 | 0.024 | 0.020 | 1.80 | 0.85 | 45 | 57 | same (944) |

## stratified-negation

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| sg/sg_d500_parsize5000_sibsize1000 | 0.040 | 0.018 | 2.316 | 1.800 | 0.77 | 0.78 | 99 | 172 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000 | 0.040 | 0.018 | 3.924 | 4.110 | 1.04 | 1.05 | 344 | 603 | same (0) |
