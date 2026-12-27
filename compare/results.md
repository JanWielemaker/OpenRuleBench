# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-111-gb872c03c3, RelWithDebInfo build
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Tabling: declared
- Runs: 3 per engine, 1 case(s) at a time, one core each, after screening 6 in parallel
- Limits: 120 s, 12 GB
- Load at start: 2.4
- Data seed: 1

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. It is the fairest number, as XSB creates indexes while loading and SWI-Prolog when they are first used by a query. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 61 | 56 | 0.50 | 0.91 | 5 | 1 | 0 |
| large-joins | 39 | 29 | 0.90 | 0.71 | 10 | 9 | 0 |
| stratified-negation | 10 | 10 | 0.81 | 1.60 | 0 | 0 | 0 |
| nonstratified-negation | 10 | 10 | 1.68 | 5.82 | 0 | 0 | 0 |
| compound-terms | 14 | 13 | 0.41 | 0.41 | 0 | 0 | 0 |
| indexing | 15 | 10 | 0.15 | 0.39 | 5 | 0 | 0 |
| wordnet | 15 | 15 | 1.67 | 1.28 | 0 | 0 | 0 |
| lubm | 3 | 3 | 1.37 | 3.60 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 146 compared cases: **0.66**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc/tc_d1000_parsize50000_cyc | 0.350 | 0.146 | 3.494 | 2.464 | 0.68 | 0.71 | 140 | 142 | same (1000000) |
| tc_bf/tc_d1000_parsize50000_cyc | 0.337 | 0.146 | 1.627 | 0.996 | 0.58 | 0.61 | 86 | 127 | same (1000) |
| tc_fb/tc_d1000_parsize50000_cyc | 0.346 | 0.147 | 0.004 | 0.023 | 0.49 | - | 23 | 33 | same (1000) |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 0.040 | 0.018 | 1.161 | 0.881 | 0.75 | 0.76 | 44 | 48 | same (250000) |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.041 | 0.018 | 0.961 | 0.739 | 0.76 | 0.77 | 31 | 43 | same (500) |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 0.042 | 0.018 | 1.255 | 0.832 | 0.66 | 0.66 | 31 | 50 | same (500) |
| tc/tc_d1000_parsize50000_nocyc | 0.358 | 0.146 | 0.912 | 0.843 | 0.78 | 0.92 | 82 | 89 | same (469825) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.364 | 0.146 | 0.324 | 0.276 | 0.61 | 0.85 | 41 | 48 | same (972) |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.368 | 0.146 | 0.004 | 0.024 | 0.45 | - | 22 | 33 | same (0) |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.039 | 0.018 | 0.733 | 0.545 | 0.73 | 0.74 | 38 | 41 | same (198760) |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.040 | 0.018 | 0.404 | 0.235 | 0.57 | 0.58 | 22 | 28 | same (455) |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.041 | 0.018 | 0.842 | 0.360 | 0.43 | 0.43 | 24 | 30 | same (448) |
| wine | 0.006 | 0.002 | 1.140 | 3.065 | 2.68 | 2.69 | 320 | 463 | same (89) |
| tc/tc_d1000_parsize250000_cyc | 2.437 | 0.722 | 19.300 | 8.812 | 0.44 | 0.46 | 221 | 236 | same (1000000) |
| tc_bf/tc_d1000_parsize250000_cyc | 2.452 | 0.727 | 8.128 | 3.858 | 0.43 | 0.47 | 167 | 211 | same (1000) |
| tc_fb/tc_d1000_parsize250000_cyc | 2.413 | 0.723 | 0.023 | 0.129 | 0.35 | 5.62 | 53 | 85 | same (1000) |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 0.041 | 0.018 | 1.793 | 1.903 | 1.05 | 1.06 | 126 | 116 | same (1000000) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.018 | 1.384 | 1.279 | 0.91 | 0.92 | 72 | 103 | same (1000) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.018 | 1.940 | 1.458 | 0.75 | 0.75 | 73 | 109 | same (1000) |
| tc/tc_d1000_parsize250000_nocyc | 3.233 | 0.723 | 5.483 | 4.860 | 0.65 | 0.89 | 166 | 190 | same (497620) |
| tc_bf/tc_d1000_parsize250000_nocyc | 3.098 | 0.728 | 2.054 | 1.466 | 0.43 | 0.71 | 73 | 83 | same (993) |
| tc_fb/tc_d1000_parsize250000_nocyc | 3.095 | 0.720 | 0.051 | 0.166 | 0.28 | 3.26 | 53 | 85 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.040 | 0.018 | 0.587 | 0.598 | 0.98 | 1.02 | 74 | 78 | same (532318) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.040 | 0.018 | 0.036 | 0.026 | 0.57 | 0.73 | 20 | 26 | same (781) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.041 | 0.018 | 0.556 | 0.243 | 0.44 | 0.44 | 35 | 46 | same (751) |
| tc/tc_d1000_parsize500000_cyc | 11.769 | 1.439 | 43.866 | 26.645 | 0.51 | 0.61 | 326 | 349 | same (1000000) |
| tc_bf/tc_d1000_parsize500000_cyc | 11.506 | 1.432 | 16.406 | 7.420 | 0.32 | 0.45 | 264 | 308 | same (1000) |
| tc_fb/tc_d1000_parsize500000_cyc | 11.631 | 1.436 | 0.051 | 0.274 | 0.15 | 5.37 | 91 | 151 | same (1000) |
| sg/sg_d500_parsize10000_sibsize2000_cyc | 0.080 | 0.035 | 4.040 | 2.761 | 0.68 | 0.68 | 46 | 50 | same (250000) |
| sg_bf/sg_d500_parsize10000_sibsize2000_cyc | 0.082 | 0.035 | 3.241 | 2.342 | 0.72 | 0.72 | 32 | 46 | same (500) |
| sg_fb/sg_d500_parsize10000_sibsize2000_cyc | 0.082 | 0.035 | 4.152 | 2.562 | 0.61 | 0.62 | 32 | 53 | same (500) |
| tc/tc_d1000_parsize500000_nocyc | 19.790 | 1.445 | 11.802 | 15.444 | 0.53 | 1.31 | 271 | 308 | same (499600) |
| tc_bf/tc_d1000_parsize500000_nocyc | 19.661 | 1.442 | 4.385 | 2.967 | 0.18 | 0.68 | 112 | 125 | same (1000) |
| tc_fb/tc_d1000_parsize500000_nocyc | 19.628 | 1.449 | 0.112 | 0.361 | 0.09 | 3.22 | 91 | 151 | same (1) |
| sg/sg_d500_parsize10000_sibsize2000_nocyc | 0.081 | 0.035 | 3.693 | 2.555 | 0.69 | 0.69 | 44 | 46 | same (232327) |
| sg_bf/sg_d500_parsize10000_sibsize2000_nocyc | 0.083 | 0.035 | 2.371 | 1.492 | 0.62 | 0.63 | 25 | 30 | same (487) |
| sg_fb/sg_d500_parsize10000_sibsize2000_nocyc | 0.079 | 0.035 | 4.305 | 1.983 | 0.46 | 0.46 | 26 | 32 | same (484) |
| tc/tc_d2000_parsize500000_cyc | 14.125 | 1.453 | timeout | 42.736 | - | - | 654 | 622 | - |
| tc_bf/tc_d2000_parsize500000_cyc | 7.365 | 1.445 | 43.221 | 18.453 | 0.39 | 0.43 | 432 | 537 | same (2000) |
| tc_fb/tc_d2000_parsize500000_cyc | 7.252 | 1.450 | 0.049 | 0.281 | 0.24 | 5.73 | 92 | 152 | same (2000) |
| sg/sg_d1000_parsize10000_sibsize2000_cyc | 0.078 | 0.035 | 5.359 | 4.647 | 0.86 | 0.87 | 128 | 119 | same (1000000) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_cyc | 0.081 | 0.035 | 4.178 | 3.539 | 0.84 | 0.85 | 74 | 105 | same (1000) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_cyc | 0.080 | 0.036 | 5.736 | 3.904 | 0.68 | 0.68 | 74 | 112 | same (1000) |
| tc/tc_d2000_parsize500000_nocyc | 11.762 | 1.445 | 53.755 | 44.358 | 0.70 | 0.83 | 435 | 457 | same (1983920) |
| tc_bf/tc_d2000_parsize500000_nocyc | 12.016 | 1.448 | 9.058 | 5.923 | 0.35 | 0.65 | 173 | 186 | same (1995) |
| tc_fb/tc_d2000_parsize500000_nocyc | 11.547 | 1.434 | 0.128 | 0.371 | 0.15 | 2.90 | 91 | 151 | same (0) |
| sg/sg_d1000_parsize10000_sibsize2000_nocyc | 0.083 | 0.035 | 3.430 | 3.472 | 1.00 | 1.01 | 102 | 98 | same (768570) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_nocyc | 0.079 | 0.035 | 1.355 | 0.842 | 0.61 | 0.62 | 40 | 48 | same (912) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_nocyc | 0.083 | 0.035 | 3.459 | 1.534 | 0.44 | 0.44 | 47 | 57 | same (895) |
| tc/tc_d2000_parsize1000000_cyc | 52.698 | 2.909 | timeout | 97.266 | - | - | 668 | 854 | - |
| tc_bf/tc_d2000_parsize1000000_cyc | 52.172 | 2.901 | timeout | 33.680 | - | - | 492 | 731 | - |
| tc_fb/tc_d2000_parsize1000000_cyc | 40.987 | 2.906 | 0.107 | 0.591 | 0.09 | 5.52 | 168 | 283 | same (2000) |
| sg/sg_d500_parsize20000_sibsize4000_cyc | 0.163 | 0.070 | 14.702 | 9.722 | 0.66 | 0.66 | 50 | 55 | same (250000) |
| sg_bf/sg_d500_parsize20000_sibsize4000_cyc | 0.166 | 0.069 | 11.886 | 8.257 | 0.69 | 0.69 | 36 | 52 | same (500) |
| sg_fb/sg_d500_parsize20000_sibsize4000_cyc | 0.165 | 0.070 | 14.855 | 8.603 | 0.58 | 0.58 | 36 | 60 | same (500) |
| tc/tc_d2000_parsize1000000_nocyc | 102.517 | 3.165 | timeout | timeout | - | - | 413 | 688 | - |
| tc_bf/tc_d2000_parsize1000000_nocyc | 103.722 | 2.903 | timeout | 11.890 | - | - | 218 | 271 | - |
| tc_fb/tc_d2000_parsize1000000_nocyc | 71.998 | 2.910 | 0.231 | 0.796 | 0.05 | 3.45 | 168 | 282 | same (0) |
| sg/sg_d500_parsize20000_sibsize4000_nocyc | 0.167 | 0.070 | 14.711 | 10.284 | 0.70 | 0.70 | 49 | 52 | same (240424) |
| sg_bf/sg_d500_parsize20000_sibsize4000_nocyc | 0.169 | 0.070 | 11.558 | 8.057 | 0.69 | 0.70 | 28 | 33 | same (493) |
| sg_fb/sg_d500_parsize20000_sibsize4000_nocyc | 0.166 | 0.070 | 16.911 | 8.665 | 0.51 | 0.51 | 28 | 35 | same (490) |

## large-joins

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.022 | 0.052 | 5.233 | 4.288 | 0.83 | 0.82 | 84 | 98 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.023 | 0.052 | 0.129 | 0.119 | 1.14 | 0.93 | 62 | 93 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.022 | 0.052 | 0.009 | 0.012 | 2.06 | - | 28 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.023 | 0.052 | 0.004 | 0.009 | 2.26 | - | 21 | 27 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.023 | 0.052 | 0.000 | 0.004 | 2.42 | - | 21 | 26 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.021 | 0.052 | 0.000 | 0.002 | 2.59 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.022 | 0.052 | 1.676 | 0.457 | 0.30 | 0.27 | 21 | 28 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.024 | 0.052 | 0.017 | 0.009 | 1.49 | - | 21 | 27 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.024 | 0.052 | 0.002 | 0.004 | 2.16 | - | 21 | 27 | same (92) |
| join_duplicate_a/d1000_relsize10000_cyc | 0.332 | 0.145 | 16.084 | 8.324 | 0.52 | 0.52 | 21 | 27 | unchecked (xsb timeout) |
| join_duplicate_b1/d1000_relsize10000_cyc | 0.332 | 0.145 | 0.168 | 0.093 | 0.48 | 0.56 | 21 | 27 | same (4999710) |
| join_duplicate_b2/d1000_relsize10000_cyc | 0.335 | 0.145 | 0.016 | 0.015 | 0.46 | - | 21 | 26 | same (499985) |
| join2 | - | - | 0.550 | 0.621 | 1.13 | 1.13 | 228 | 336 | same (12380495) |
| dblp | 23.655 | 8.594 | 0.736 | 2.184 | 0.44 | 2.97 | 409 | 777 | same (4035) |
| mondial | 0.992 | 0.231 | 0.002 | 0.093 | 0.33 | - | 48 | 44 | same (888) |
| join_a/d1000_relsize50000_cyc | 0.152 | 0.281 | timeout | timeout | - | - | 71 | 76 | - |
| join_b1/d1000_relsize50000_cyc | 0.135 | 0.243 | 6.850 | 5.824 | 0.87 | 0.85 | 109 | 128 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.142 | 0.242 | 0.370 | 0.229 | 0.92 | 0.62 | 104 | 136 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.135 | 0.243 | 10.045 | 10.705 | 1.08 | 1.07 | 45 | 61 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.139 | 0.242 | 0.005 | 0.022 | 1.85 | - | 45 | 58 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.134 | 0.242 | 0.000 | 0.012 | 1.90 | - | 45 | 56 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.153 | 0.266 | timeout | timeout | - | - | 45 | 62 | - |
| join_fb_b1/d1000_relsize50000_cyc | 0.133 | 0.242 | 1.116 | 0.134 | 0.30 | 0.12 | 45 | 59 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.136 | 0.242 | 0.025 | 0.020 | 1.63 | 0.81 | 45 | 57 | same (944) |
| join_duplicate_a/d1000_relsize50000_cyc | 2.126 | 0.760 | timeout | timeout | - | - | 45 | 60 | - |
| join_duplicate_b1/d1000_relsize50000_cyc | 1.666 | 0.726 | 15.211 | 8.123 | 0.52 | 0.53 | 45 | 58 | unchecked (xsb timeout) |
| join_duplicate_b2/d1000_relsize50000_cyc | 1.690 | 0.719 | 0.307 | 0.198 | 0.46 | 0.64 | 45 | 56 | same (12500205) |
| join_a/d1000_relsize250000_cyc | 7.966 | 1.223 | timeout | timeout | - | - | 167 | 222 | - |
| join_b1/d1000_relsize250000_cyc | 8.339 | 1.299 | timeout | timeout | - | - | 230 | 278 | - |
| join_b2/d1000_relsize250000_cyc | 2.200 | 1.197 | 10.355 | 10.215 | 0.91 | 0.99 | 231 | 278 | same (1000000) |
| join_bf_a/d1000_relsize250000_cyc | 8.214 | 1.352 | timeout | timeout | - | - | 168 | 230 | - |
| join_bf_b1/d1000_relsize250000_cyc | 2.252 | 1.199 | 0.591 | 1.733 | 1.04 | 2.93 | 168 | 215 | same (1000) |
| join_bf_b2/d1000_relsize250000_cyc | 2.242 | 1.200 | 0.003 | 0.072 | 0.57 | - | 168 | 207 | same (1000) |
| join_fb_a/d1000_relsize250000_cyc | 8.572 | 1.298 | timeout | timeout | - | - | 168 | 230 | - |
| join_fb_b1/d1000_relsize250000_cyc | 8.582 | 1.202 | timeout | 8.335 | - | - | 168 | 216 | - |
| join_fb_b2/d1000_relsize250000_cyc | 2.272 | 1.196 | 1.238 | 0.116 | 0.37 | 0.09 | 168 | 208 | same (1000) |
| join_duplicate_a/d1000_relsize250000_cyc | 18.803 | 3.883 | timeout | timeout | - | - | 167 | 226 | - |
| join_duplicate_b1/d1000_relsize250000_cyc | 19.084 | 3.890 | timeout | timeout | - | - | 167 | 211 | - |
| join_duplicate_b2/d1000_relsize250000_cyc | 10.056 | 3.595 | 9.383 | 21.201 | 1.28 | 2.26 | 167 | 203 | unchecked (xsb timeout) |

## stratified-negation

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| sg/sg_d500_parsize5000_sibsize1000 | 0.040 | 0.018 | 1.374 | 1.414 | 1.01 | 1.03 | 107 | 158 | same (0) |
| win/win_upper50000 | 0.670 | 0.293 | 0.046 | 0.154 | 0.62 | 3.34 | 42 | 94 | same (33336) |
| sg/sg_d1000_parsize5000_sibsize1000 | 0.041 | 0.018 | 2.491 | 4.205 | 1.67 | 1.69 | 380 | 564 | same (0) |
| win/win_upper100000 | 1.336 | 0.585 | 0.117 | 0.346 | 0.64 | 2.96 | 69 | 169 | same (66670) |
| sg/sg_d500_parsize10000_sibsize2000 | 0.078 | 0.035 | 4.241 | 3.300 | 0.77 | 0.78 | 109 | 158 | same (0) |
| win/win_upper250000 | 3.264 | 1.463 | 0.414 | 0.921 | 0.65 | 2.23 | 151 | 388 | same (166669) |
| sg/sg_d1000_parsize10000_sibsize2000 | 0.081 | 0.035 | 6.328 | 7.480 | 1.17 | 1.18 | 382 | 571 | same (0) |
| win/win_upper500000 | 6.676 | 2.929 | 0.911 | 1.997 | 0.65 | 2.19 | 287 | 758 | same (333336) |
| sg/sg_d500_parsize20000_sibsize4000 | 0.165 | 0.070 | 14.974 | 10.101 | 0.67 | 0.67 | 113 | 158 | same (0) |
| win/win_upper1000000 | 13.158 | 5.909 | 1.959 | 4.234 | 0.67 | 2.16 | 560 | 1498 | same (666669) |

## nonstratified-negation

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| win/win_upper50000 | 0.334 | 0.146 | 0.046 | 0.375 | 1.36 | 8.15 | 83 | 311 | same (50000) |
| magicset/ms_d1000_relsize10000 | 0.149 | 0.067 | 0.296 | 1.111 | 2.66 | 3.75 | 406 | 312 | same (0) |
| win/win_upper100000 | 0.654 | 0.290 | 0.091 | 0.792 | 1.47 | 8.70 | 156 | 594 | same (100000) |
| magicset/ms_d1000_relsize50000 | 0.675 | 0.295 | 0.322 | 1.167 | 1.46 | 3.62 | 408 | 336 | same (0) |
| win/win_upper250000 | 1.666 | 0.732 | 0.229 | 2.222 | 1.56 | 9.70 | 376 | 1512 | same (250000) |
| magicset/ms_d5000_relsize100000 | 1.384 | 0.623 | 8.065 | 29.414 | 3.17 | 3.65 | 12312 | 7047 | same (0) |
| win/win_upper500000 | 3.301 | 1.465 | 0.473 | 4.494 | 1.58 | 9.50 | 746 | 3017 | same (500000) |
| magicset/ms_d1000_relsize250000 | 3.352 | 1.454 | 0.407 | 1.528 | 0.79 | 3.75 | 428 | 435 | same (0) |
| win/win_upper1000000 | 6.590 | 2.927 | 0.969 | 9.377 | 1.62 | 9.68 | 1486 | 5994 | same (1000000) |
| magicset/ms_d5000_relsize500000 | 6.663 | 2.929 | 8.302 | 31.377 | 2.29 | 3.78 | 12347 | 7238 | same (0) |

## compound-terms

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| queens/queens8 | - | - | 0.001 | 0.001 | - | - | 19 | 19 | same (92) |
| puzzle16/steps14 | - | - | 0.974 | 0.383 | 0.39 | 0.39 | 35 | 29 | - |
| bitrev/length16 | - | - | 1.563 | 0.528 | 0.34 | 0.34 | 84 | 156 | same (65536) |
| queens/queens10 | - | - | 0.026 | 0.033 | 1.25 | 1.25 | 19 | 19 | same (724) |
| puzzle16/steps16 | - | - | 1.723 | 0.643 | 0.37 | 0.37 | 50 | 34 | - |
| bitrev/length17 | - | - | 3.910 | 1.170 | 0.30 | 0.30 | 154 | 294 | same (131072) |
| queens/queens12 | - | - | 0.798 | 1.010 | 1.27 | 1.27 | 19 | 19 | same (14200) |
| puzzle16/steps18 | - | - | 3.533 | 1.235 | 0.35 | 0.35 | 82 | 48 | - |
| bitrev/length18 | - | - | 10.942 | 2.563 | 0.23 | 0.23 | 314 | 570 | same (262144) |
| queens/queens14 | - | - | 30.115 | 39.353 | 1.31 | 1.31 | 19 | 19 | same (365596) |
| puzzle16/steps20 | - | - | 5.948 | 2.121 | 0.36 | 0.36 | 124 | 71 | - |
| bitrev/length19 | - | - | 30.043 | 5.430 | 0.18 | 0.18 | 614 | 1120 | same (524288) |
| puzzle16/steps22 | - | - | 13.682 | 4.654 | 0.34 | 0.34 | 248 | 128 | - |
| bitrev/length20 | - | - | 66.766 | 11.733 | 0.18 | 0.18 | 1181 | 2218 | same (1048576) |

## indexing

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| test/upper50000_pattern(1,i) | 0.291 | 0.014 | timeout | 0.028 | - | - | 23 | 30 | - |
| test/upper50000_pattern(i,1) | 0.252 | 0.014 | 0.067 | 0.027 | 0.13 | 0.41 | 25 | 30 | - |
| test/upper50000_pattern(i,i) | 0.245 | 0.013 | 0.065 | 0.030 | 0.14 | 0.47 | 25 | 32 | - |
| test/upper100000_pattern(1,i) | 0.558 | 0.028 | timeout | 0.058 | - | - | 28 | 42 | - |
| test/upper100000_pattern(i,1) | 0.498 | 0.027 | 0.141 | 0.057 | 0.13 | 0.41 | 31 | 42 | - |
| test/upper100000_pattern(i,i) | 0.498 | 0.030 | 0.145 | 0.063 | 0.14 | 0.43 | 31 | 46 | - |
| test/upper250000_pattern(1,i) | 1.347 | 0.074 | timeout | 0.183 | - | - | 42 | 74 | - |
| test/upper250000_pattern(i,1) | 1.239 | 0.069 | 0.417 | 0.178 | 0.15 | 0.43 | 52 | 74 | - |
| test/upper250000_pattern(i,i) | 1.233 | 0.079 | 0.422 | 0.199 | 0.17 | 0.47 | 52 | 82 | - |
| test/upper500000_pattern(1,i) | 2.706 | 0.141 | timeout | 0.418 | - | - | 44 | 130 | - |
| test/upper500000_pattern(i,1) | 2.436 | 0.141 | 1.086 | 0.394 | 0.15 | 0.36 | 93 | 130 | - |
| test/upper500000_pattern(i,i) | 2.445 | 0.162 | 1.107 | 0.437 | 0.17 | 0.39 | 94 | 146 | - |
| test/upper1000000_pattern(1,i) | 5.432 | 0.280 | timeout | 0.901 | - | - | 46 | 241 | - |
| test/upper1000000_pattern(i,1) | 4.950 | 0.279 | 3.053 | 0.864 | 0.14 | 0.28 | 164 | 241 | - |
| test/upper1000000_pattern(i,i) | 4.877 | 0.322 | 3.048 | 0.967 | 0.16 | 0.32 | 164 | 273 | - |

## wordnet

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| SameSynset | 0.173 | 0.326 | 0.072 | 0.056 | 1.56 | 0.78 | 61 | 83 | same (558996) |
| AllGlosses | 0.346 | 0.523 | 0.046 | 0.042 | 1.44 | 0.92 | 89 | 114 | same (223716) |
| AllDirectHypernyms | 0.219 | 0.420 | 0.082 | 0.078 | 1.65 | 0.95 | 78 | 102 | same (329402) |
| AllHypernyms | 0.229 | 0.421 | 0.372 | 0.369 | 1.32 | 0.99 | 154 | 201 | same (2323413) |
| AllDirectHyponyms | 0.217 | 0.427 | 0.124 | 0.089 | 1.51 | 0.72 | 78 | 100 | same (329402) |
| AllHyponyms | 0.238 | 0.424 | 0.606 | 0.438 | 1.03 | 0.72 | 135 | 185 | same (2323413) |
| AllDirectMeronyms | 0.177 | 0.337 | 0.038 | 0.044 | 1.77 | 1.17 | 64 | 86 | same (60486) |
| AllMeronyms | 0.180 | 0.339 | 0.122 | 0.164 | 1.66 | 1.34 | 88 | 118 | same (487501) |
| AllDirectHolonyms | 0.173 | 0.337 | 0.030 | 0.042 | 1.86 | 1.40 | 64 | 86 | same (60486) |
| AllHolonyms | 0.178 | 0.342 | 0.086 | 0.157 | 1.89 | 1.83 | 93 | 122 | same (487501) |
| AllDirectTroponyms | 0.168 | 0.328 | 0.014 | 0.036 | 2.01 | - | 61 | 84 | same (2352) |
| AllTroponyms | 0.171 | 0.328 | 0.029 | 0.123 | 2.26 | 4.26 | 86 | 113 | same (2653) |
| AllDirectAdjectiveClusters | 0.188 | 0.347 | 0.039 | 0.044 | 1.69 | 1.12 | 65 | 88 | same (50746) |
| AllAdjectiveClusters | 0.184 | 0.347 | 0.136 | 0.211 | 1.74 | 1.55 | 100 | 129 | same (688452) |
| AllAntonyms | 0.176 | 0.335 | 0.028 | 0.083 | 2.04 | 2.96 | 63 | 90 | same (12949) |

## lubm

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| query1 | 1.625 | 2.134 | 0.000 | 0.039 | 1.34 | - | 195 | 241 | same (4) |
| query2 | 1.598 | 2.127 | 0.032 | 0.103 | 1.37 | 3.21 | 216 | 286 | same (28) |
| query9 | 1.593 | 2.129 | 0.040 | 0.162 | 1.40 | 4.05 | 200 | 282 | same (2540) |
