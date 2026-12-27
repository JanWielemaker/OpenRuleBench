# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-94-gfdf7c0733, RelWithDebInfo build
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Tabling: variant
- Runs: 3 per engine, 1 case(s) at a time, one core each, after screening 6 in parallel
- Limits: 120 s, 12 GB
- Load at start: 3.0
- Data seed: 1

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. It is the fairest number, as XSB creates indexes while loading and SWI-Prolog when they are first used by a query. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 25 | 25 | 0.85 | 1.21 | 0 | 0 | 0 |
| large-joins | 18 | 16 | 2.82 | 0.61 | 2 | 2 | 0 |
| stratified-negation | 2 | 2 | 0.90 | 0.90 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 43 compared cases: **1.33**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc/tc_d1000_parsize50000_cyc | 0.345 | 0.169 | 5.318 | 9.718 | 1.74 | 1.83 | 127 | 176 | same (1000000) |
| tc_bf/tc_d1000_parsize50000_cyc | 0.337 | 0.168 | 1.666 | 7.501 | 3.83 | 4.50 | 86 | 126 | same (1000) |
| tc_fb/tc_d1000_parsize50000_cyc | 0.349 | 0.168 | 0.004 | 0.023 | 0.54 | - | 22 | 33 | same (1000) |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 0.040 | 0.021 | 2.157 | 1.459 | 0.67 | 0.68 | 41 | 60 | same (250000) |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.041 | 0.021 | 0.971 | 0.717 | 0.73 | 0.74 | 30 | 44 | same (500) |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 0.041 | 0.021 | 1.292 | 0.811 | 0.62 | 0.63 | 31 | 50 | same (500) |
| tc/tc_d1000_parsize50000_nocyc | 0.356 | 0.167 | 0.894 | 1.370 | 1.23 | 1.53 | 68 | 87 | same (469825) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.372 | 0.168 | 0.330 | 0.285 | 0.65 | 0.86 | 41 | 48 | same (972) |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.364 | 0.168 | 0.004 | 0.024 | 0.52 | - | 22 | 33 | same (0) |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.040 | 0.021 | 1.224 | 0.736 | 0.60 | 0.60 | 35 | 43 | same (198760) |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.041 | 0.021 | 0.402 | 0.233 | 0.57 | 0.58 | 23 | 28 | same (455) |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.039 | 0.021 | 0.848 | 0.362 | 0.43 | 0.43 | 24 | 30 | same (448) |
| wine | 0.006 | 0.003 | 9.491 | 76.861 | 8.09 | 8.10 | 8250 | 11383 | same (89) |
| tc/tc_d1000_parsize250000_cyc | 2.355 | 0.833 | 27.483 | 51.079 | 1.74 | 1.86 | 212 | 247 | same (1000000) |
| tc_bf/tc_d1000_parsize250000_cyc | 2.371 | 0.835 | 8.128 | 40.173 | 3.91 | 4.94 | 167 | 201 | same (1000) |
| tc_fb/tc_d1000_parsize250000_cyc | 2.353 | 0.836 | 0.023 | 0.125 | 0.40 | 5.43 | 53 | 85 | same (1000) |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.020 | 3.266 | 2.411 | 0.74 | 0.74 | 113 | 150 | same (1000000) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.021 | 1.363 | 1.271 | 0.92 | 0.93 | 72 | 103 | same (1000) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.020 | 1.926 | 1.455 | 0.75 | 0.76 | 73 | 111 | same (1000) |
| tc/tc_d1000_parsize250000_nocyc | 3.119 | 0.830 | 6.124 | 7.817 | 0.94 | 1.28 | 101 | 128 | same (497620) |
| tc_bf/tc_d1000_parsize250000_nocyc | 3.083 | 0.831 | 2.062 | 1.479 | 0.45 | 0.72 | 73 | 83 | same (993) |
| tc_fb/tc_d1000_parsize250000_nocyc | 3.075 | 0.834 | 0.036 | 0.165 | 0.32 | 4.57 | 53 | 85 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.041 | 0.020 | 0.853 | 0.542 | 0.63 | 0.64 | 65 | 84 | same (532318) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.041 | 0.020 | 0.037 | 0.027 | 0.60 | 0.72 | 20 | 27 | same (781) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.040 | 0.020 | 0.558 | 0.241 | 0.44 | 0.43 | 35 | 46 | same (751) |

## large-joins

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.021 | 0.167 | 4.753 | 3.447 | 0.76 | 0.73 | 76 | 98 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.022 | 0.167 | 0.098 | 0.121 | 2.38 | 1.23 | 57 | 93 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.024 | 0.167 | 0.009 | 0.016 | 5.73 | - | 27 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.021 | 0.167 | 0.004 | 0.019 | 7.43 | - | 21 | 28 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.024 | 0.167 | 0.000 | 0.010 | 7.35 | - | 21 | 27 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.022 | 0.167 | 0.000 | 0.007 | 7.89 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.022 | 0.167 | 1.675 | 0.406 | 0.34 | 0.24 | 21 | 28 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.021 | 0.166 | 0.017 | 0.014 | 4.75 | - | 21 | 27 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.023 | 0.167 | 0.002 | 0.007 | 6.97 | - | 21 | 27 | same (92) |
| join_a/d1000_relsize50000_cyc | 0.155 | 0.871 | timeout | timeout | - | - | 74 | 108 | - |
| join_b1/d1000_relsize50000_cyc | 0.139 | 0.828 | 6.005 | 4.881 | 0.93 | 0.81 | 101 | 128 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.136 | 0.831 | 0.330 | 0.251 | 2.32 | 0.76 | 97 | 136 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.134 | 0.830 | 9.270 | 7.379 | 0.87 | 0.80 | 45 | 62 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.136 | 0.826 | 0.004 | 0.054 | 6.24 | - | 45 | 59 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.138 | 0.835 | 0.000 | 0.033 | 6.29 | - | 45 | 58 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.154 | 0.846 | timeout | timeout | - | - | 45 | 62 | - |
| join_fb_b1/d1000_relsize50000_cyc | 0.136 | 0.835 | 1.127 | 0.148 | 0.78 | 0.13 | 45 | 59 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.130 | 0.826 | 0.025 | 0.035 | 5.63 | 1.40 | 45 | 57 | same (944) |

## stratified-negation

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| sg/sg_d500_parsize5000_sibsize1000 | 0.040 | 0.020 | 2.311 | 1.791 | 0.77 | 0.78 | 99 | 173 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000 | 0.040 | 0.020 | 3.927 | 4.123 | 1.04 | 1.05 | 344 | 604 | same (0) |
