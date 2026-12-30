# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-160-ga9770cc00, PGO build
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Tabling: declared
- Runs: 3 per engine, 1 case(s) at a time, one core each, after screening 6 in parallel
- Limits: 600 s, 16 GB
- Load at start: 3.5
- Data seed: 1
- Results from an earlier run: XSB 121 of 167

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. XSB creates indexes while loading. SWI-Prolog normally does so when a query first needs them. Here, it creates the indexes the query needs at the end of loading: "index SWI" is the part of "load SWI" this takes. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 61 | 61 | 0.34 | 0.72 | 0 | 0 | 0 |
| large-joins | 39 | 39 | 0.71 | 0.53 | 0 | 0 | 0 |
| stratified-negation | 10 | 10 | 1.14 | 1.12 | 0 | 0 | 0 |
| nonstratified-negation | 10 | 10 | 2.62 | 2.98 | 0 | 0 | 0 |
| compound-terms | 14 | 13 | 0.39 | 0.39 | 0 | 0 | 0 |
| indexing | 15 | 11 | 0.06 | 0.13 | 4 | 0 | 0 |
| wordnet | 15 | 15 | 1.24 | 0.92 | 0 | 0 | 0 |
| lubm | 3 | 3 | 0.73 | 2.28 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 162 compared cases: **0.51**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc/tc_d1000_parsize50000_cyc | 0.035 | 0.032 | 0.000 | 3.465 | 2.492 | 0.72 | 0.72 | 140 | 143 | same (1000000) |
| tc_bf/tc_d1000_parsize50000_cyc | 0.032 | 0.034 | 0.002 | 0.002 | 0.002 | 1.07 | - | 22 | 28 | same (1000) |
| tc_fb/tc_d1000_parsize50000_cyc | 0.034 | 0.039 | 0.006 | 0.004 | 0.005 | 1.15 | - | 23 | 34 | same (1000) |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 1.136 | 0.734 | 0.65 | 0.65 | 44 | 48 | same (250000) |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 0.939 | 0.623 | 0.67 | 0.66 | 30 | 42 | same (500) |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.001 | 1.259 | 0.704 | 0.56 | 0.56 | 31 | 48 | same (500) |
| tc/tc_d1000_parsize50000_nocyc | 0.053 | 0.032 | 0.000 | 0.925 | 0.858 | 0.91 | 0.93 | 82 | 90 | same (469825) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.054 | 0.034 | 0.002 | 0.002 | 0.002 | 0.65 | - | 22 | 29 | same (972) |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.056 | 0.038 | 0.006 | 0.004 | 0.006 | 0.74 | - | 23 | 34 | same (0) |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.731 | 0.488 | 0.67 | 0.67 | 38 | 41 | same (198760) |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.403 | 0.250 | 0.63 | 0.62 | 23 | 28 | same (455) |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.001 | 0.843 | 0.379 | 0.46 | 0.45 | 24 | 30 | same (448) |
| wine | 0.001 | 0.004 | 0.000 | 1.168 | 2.518 | 2.16 | 2.16 | 320 | 463 | same (89) |
| tc/tc_d1000_parsize250000_cyc | 0.802 | 0.151 | 0.000 | 19.279 | 9.374 | 0.47 | 0.49 | 221 | 235 | same (1000000) |
| tc_bf/tc_d1000_parsize250000_cyc | 0.820 | 0.164 | 0.012 | 0.014 | 0.017 | 0.22 | - | 53 | 68 | same (1000) |
| tc_fb/tc_d1000_parsize250000_cyc | 0.798 | 0.193 | 0.041 | 0.023 | 0.027 | 0.27 | 1.15 | 53 | 93 | same (1000) |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 1.787 | 1.610 | 0.90 | 0.90 | 126 | 117 | same (1000000) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 0.002 | 0.007 | 0.000 | 1.359 | 0.916 | 0.68 | 0.67 | 72 | 100 | same (1000) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.001 | 1.911 | 1.108 | 0.58 | 0.58 | 72 | 110 | same (1000) |
| tc/tc_d1000_parsize250000_nocyc | 1.513 | 0.151 | 0.000 | 5.397 | 4.930 | 0.74 | 0.91 | 167 | 190 | same (497620) |
| tc_bf/tc_d1000_parsize250000_nocyc | 1.517 | 0.166 | 0.013 | 0.030 | 0.017 | 0.12 | - | 53 | 68 | same (993) |
| tc_fb/tc_d1000_parsize250000_nocyc | 1.494 | 0.194 | 0.042 | 0.036 | 0.034 | 0.15 | 0.94 | 53 | 92 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.564 | 0.490 | 0.87 | 0.87 | 74 | 74 | same (532318) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.038 | 0.025 | 0.77 | 0.65 | 20 | 26 | same (781) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.001 | 0.561 | 0.241 | 0.44 | 0.43 | 35 | 46 | same (751) |
| tc/tc_d1000_parsize500000_cyc | 8.019 | 0.302 | 0.000 | 43.609 | 28.583 | 0.56 | 0.66 | 326 | 348 | same (1000000) |
| tc_bf/tc_d1000_parsize500000_cyc | 7.967 | 0.325 | 0.027 | 0.039 | 0.037 | 0.05 | 0.94 | 91 | 118 | same (1000) |
| tc_fb/tc_d1000_parsize500000_cyc | 7.814 | 0.396 | 0.095 | 0.051 | 0.053 | 0.06 | 1.03 | 91 | 166 | same (1000) |
| sg/sg_d500_parsize10000_sibsize2000_cyc | 0.006 | 0.010 | 0.000 | 4.012 | 2.720 | 0.68 | 0.68 | 46 | 50 | same (250000) |
| sg_bf/sg_d500_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 3.226 | 2.416 | 0.75 | 0.75 | 32 | 45 | same (500) |
| sg_fb/sg_d500_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 4.109 | 2.551 | 0.62 | 0.62 | 32 | 51 | same (500) |
| tc/tc_d1000_parsize500000_nocyc | 16.372 | 0.300 | 0.000 | 11.882 | 14.649 | 0.53 | 1.23 | 272 | 308 | same (499600) |
| tc_bf/tc_d1000_parsize500000_nocyc | 16.281 | 0.330 | 0.028 | 0.089 | 0.037 | 0.02 | 0.42 | 91 | 118 | same (1000) |
| tc_fb/tc_d1000_parsize500000_nocyc | 16.694 | 0.400 | 0.098 | 0.125 | 0.075 | 0.03 | 0.60 | 91 | 166 | same (1) |
| sg/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.010 | 0.000 | 3.668 | 2.447 | 0.67 | 0.67 | 44 | 46 | same (232327) |
| sg_bf/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 2.347 | 1.488 | 0.64 | 0.63 | 25 | 30 | same (487) |
| sg_fb/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 4.279 | 1.989 | 0.47 | 0.46 | 26 | 32 | same (484) |
| tc/tc_d2000_parsize500000_cyc | 4.032 | 0.309 | 0.000 | 89.972 | 44.359 | 0.48 | 0.49 | 654 | 624 | same (4000000) |
| tc_bf/tc_d2000_parsize500000_cyc | 4.924 | 0.337 | 0.026 | 0.029 | 0.039 | 0.08 | 1.33 | 91 | 118 | same (2000) |
| tc_fb/tc_d2000_parsize500000_cyc | 4.153 | 0.403 | 0.094 | 0.049 | 0.058 | 0.11 | 1.18 | 92 | 166 | same (2000) |
| sg/sg_d1000_parsize10000_sibsize2000_cyc | 0.007 | 0.010 | 0.000 | 5.384 | 4.214 | 0.78 | 0.78 | 128 | 118 | same (1000000) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_cyc | 0.007 | 0.011 | 0.001 | 4.171 | 3.083 | 0.74 | 0.74 | 74 | 102 | same (1000) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 5.654 | 3.437 | 0.61 | 0.61 | 74 | 113 | same (1000) |
| tc/tc_d2000_parsize500000_nocyc | 8.278 | 0.307 | 0.000 | 53.237 | 45.868 | 0.75 | 0.86 | 435 | 456 | same (1983920) |
| tc_bf/tc_d2000_parsize500000_nocyc | 9.842 | 0.333 | 0.027 | 0.085 | 0.040 | 0.04 | 0.47 | 91 | 119 | same (1995) |
| tc_fb/tc_d2000_parsize500000_nocyc | 8.388 | 0.400 | 0.096 | 0.099 | 0.081 | 0.06 | 0.81 | 91 | 166 | same (0) |
| sg/sg_d1000_parsize10000_sibsize2000_nocyc | 0.007 | 0.010 | 0.000 | 3.412 | 3.560 | 1.04 | 1.04 | 102 | 99 | same (768570) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_nocyc | 0.006 | 0.011 | 0.001 | 1.343 | 0.853 | 0.64 | 0.64 | 40 | 48 | same (912) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 3.405 | 1.560 | 0.46 | 0.46 | 47 | 57 | same (895) |
| tc/tc_d2000_parsize1000000_cyc | 34.777 | 0.627 | 0.000 | 203.782 | 100.968 | 0.43 | 0.50 | 873 | 856 | same (4000000) |
| tc_bf/tc_d2000_parsize1000000_cyc | 34.625 | 0.665 | 0.054 | 0.059 | 0.081 | 0.02 | 1.37 | 167 | 218 | same (2000) |
| tc_fb/tc_d2000_parsize1000000_cyc | 34.397 | 0.842 | 0.228 | 0.105 | 0.112 | 0.03 | 1.07 | 168 | 312 | same (2000) |
| sg/sg_d500_parsize20000_sibsize4000_cyc | 0.015 | 0.018 | 0.001 | 14.607 | 10.095 | 0.69 | 0.69 | 50 | 55 | same (250000) |
| sg_bf/sg_d500_parsize20000_sibsize4000_cyc | 0.016 | 0.019 | 0.002 | 11.692 | 8.797 | 0.75 | 0.75 | 36 | 51 | same (500) |
| sg_fb/sg_d500_parsize20000_sibsize4000_cyc | 0.015 | 0.020 | 0.003 | 14.717 | 9.177 | 0.62 | 0.62 | 36 | 58 | same (500) |
| tc/tc_d2000_parsize1000000_nocyc | 64.577 | 0.608 | 0.000 | 115.987 | 101.993 | 0.57 | 0.88 | 655 | 697 | same (1994948) |
| tc_bf/tc_d2000_parsize1000000_nocyc | 64.801 | 0.666 | 0.056 | 0.177 | 0.080 | 0.01 | 0.45 | 167 | 218 | same (1999) |
| tc_fb/tc_d2000_parsize1000000_nocyc | 64.301 | 0.841 | 0.231 | 0.231 | 0.163 | 0.02 | 0.70 | 168 | 312 | same (0) |
| sg/sg_d500_parsize20000_sibsize4000_nocyc | 0.020 | 0.018 | 0.001 | 14.502 | 9.975 | 0.69 | 0.69 | 49 | 52 | same (240424) |
| sg_bf/sg_d500_parsize20000_sibsize4000_nocyc | 0.020 | 0.019 | 0.002 | 11.474 | 7.468 | 0.65 | 0.65 | 28 | 33 | same (493) |
| sg_fb/sg_d500_parsize20000_sibsize4000_nocyc | 0.018 | 0.020 | 0.003 | 17.102 | 8.043 | 0.47 | 0.47 | 28 | 35 | same (490) |

## large-joins

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.024 | 0.035 | 0.001 | 2.630 | 1.230 | 0.48 | 0.47 | 120 | 165 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 0.097 | 0.070 | 0.86 | 0.72 | 67 | 88 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.021 | 0.034 | 0.000 | 0.010 | 0.010 | 1.40 | - | 28 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.023 | 0.035 | 0.001 | 0.006 | 0.008 | 1.53 | - | 24 | 34 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.001 | 0.000 | 0.001 | 1.59 | - | 21 | 26 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.001 | 0.000 | 0.001 | 1.58 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.023 | 0.036 | 0.002 | 0.103 | 0.090 | 1.00 | 0.87 | 62 | 89 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.001 | 0.022 | 0.012 | 1.05 | - | 27 | 37 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 0.001 | 0.001 | 1.35 | - | 21 | 27 | same (92) |
| join_duplicate_a/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.001 | 12.114 | 6.209 | 0.51 | 0.51 | 471 | 728 | same (1000000) |
| join_duplicate_b1/d1000_relsize10000_cyc | 0.023 | 0.033 | 0.001 | 0.468 | 0.472 | 1.03 | 1.01 | 222 | 357 | same (639740) |
| join_duplicate_b2/d1000_relsize10000_cyc | 0.023 | 0.033 | 0.000 | 0.047 | 0.060 | 1.32 | 1.27 | 51 | 72 | same (95899) |
| join2 | - | - | 0.000 | 0.480 | 0.588 | 1.22 | 1.22 | 228 | 336 | same (12380495) |
| dblp | 2.643 | 2.936 | 0.533 | 0.737 | 0.322 | 0.96 | 0.44 | 409 | 850 | same (4035) |
| mondial | 0.186 | 0.077 | 0.003 | 0.001 | 0.008 | 0.45 | - | 48 | 38 | same (888) |
| join_a/d1000_relsize50000_cyc | 0.138 | 0.160 | 0.007 | 51.865 | 17.546 | 0.34 | 0.34 | 224 | 308 | same (1000000) |
| join_b1/d1000_relsize50000_cyc | 0.137 | 0.157 | 0.004 | 2.005 | 1.378 | 0.72 | 0.69 | 146 | 200 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.136 | 0.155 | 0.002 | 0.375 | 0.198 | 0.68 | 0.53 | 104 | 136 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.136 | 0.162 | 0.009 | 0.111 | 0.111 | 1.11 | 1.00 | 83 | 125 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.131 | 0.157 | 0.005 | 0.002 | 0.005 | 1.22 | - | 46 | 59 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.138 | 0.156 | 0.003 | 0.000 | 0.003 | 1.15 | - | 45 | 58 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.142 | 0.162 | 0.010 | 1.900 | 1.401 | 0.76 | 0.74 | 139 | 206 | same (1000) |
| join_fb_b1/d1000_relsize50000_cyc | 0.140 | 0.156 | 0.006 | 0.741 | 0.231 | 0.44 | 0.31 | 97 | 139 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.132 | 0.155 | 0.004 | 0.022 | 0.004 | 1.03 | - | 45 | 57 | same (944) |
| join_duplicate_a/d1000_relsize50000_cyc | 0.136 | 0.158 | 0.008 | 239.633 | 88.241 | 0.37 | 0.37 | 893 | 1307 | unchecked (xsb timeout) |
| join_duplicate_b1/d1000_relsize50000_cyc | 0.134 | 0.155 | 0.004 | 9.349 | 7.046 | 0.76 | 0.75 | 504 | 785 | same (1000000) |
| join_duplicate_b2/d1000_relsize50000_cyc | 0.138 | 0.153 | 0.002 | 1.683 | 1.201 | 0.74 | 0.71 | 299 | 460 | same (927692) |
| join_a/d1000_relsize250000_cyc | 2.225 | 0.789 | 0.047 | 77.972 | 31.687 | 0.41 | 0.41 | 352 | 471 | same (1000000) |
| join_b1/d1000_relsize250000_cyc | 2.234 | 0.774 | 0.024 | 20.505 | 12.891 | 0.60 | 0.63 | 271 | 350 | same (1000000) |
| join_b2/d1000_relsize250000_cyc | 2.236 | 0.757 | 0.013 | 10.297 | 5.450 | 0.50 | 0.53 | 231 | 278 | same (1000000) |
| join_bf_a/d1000_relsize250000_cyc | 2.228 | 0.801 | 0.059 | 2.180 | 1.901 | 0.61 | 0.87 | 208 | 299 | same (1000) |
| join_bf_b1/d1000_relsize250000_cyc | 2.224 | 0.787 | 0.035 | 0.019 | 0.036 | 0.37 | - | 168 | 222 | same (1000) |
| join_bf_b2/d1000_relsize250000_cyc | 2.195 | 0.765 | 0.024 | 0.003 | 0.019 | 0.36 | - | 168 | 215 | same (1000) |
| join_fb_a/d1000_relsize250000_cyc | 2.237 | 0.817 | 0.068 | 19.836 | 12.864 | 0.62 | 0.65 | 264 | 373 | same (1000) |
| join_fb_b1/d1000_relsize250000_cyc | 2.217 | 0.787 | 0.041 | 15.354 | 5.186 | 0.34 | 0.34 | 223 | 294 | same (1000) |
| join_fb_b2/d1000_relsize250000_cyc | 2.243 | 0.767 | 0.026 | 1.161 | 0.022 | 0.24 | 0.02 | 168 | 207 | same (1000) |
| join_duplicate_a/d1000_relsize250000_cyc | 2.241 | 0.793 | 0.048 | 363.576 | 155.909 | 0.43 | 0.43 | 1044 | 1480 | unchecked (xsb timeout) |
| join_duplicate_b1/d1000_relsize250000_cyc | 2.236 | 0.767 | 0.025 | 97.711 | 63.588 | 0.64 | 0.65 | 640 | 945 | same (1000000) |
| join_duplicate_b2/d1000_relsize250000_cyc | 2.252 | 0.757 | 0.013 | 46.602 | 26.999 | 0.57 | 0.58 | 439 | 617 | same (1000000) |

## stratified-negation

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| sg/sg_d500_parsize5000_sibsize1000 | 0.003 | 0.007 | 0.001 | 1.350 | 1.198 | 0.89 | 0.89 | 107 | 158 | same (0) |
| win/win_upper50000 | 0.049 | 0.068 | 0.004 | 0.047 | 0.071 | 1.45 | 1.51 | 42 | 85 | same (33336) |
| sg/sg_d1000_parsize5000_sibsize1000 | 0.003 | 0.007 | 0.001 | 2.489 | 3.531 | 1.42 | 1.42 | 380 | 562 | same (0) |
| win/win_upper100000 | 0.097 | 0.138 | 0.011 | 0.120 | 0.177 | 1.45 | 1.48 | 69 | 152 | same (66670) |
| sg/sg_d500_parsize10000_sibsize2000 | 0.006 | 0.011 | 0.001 | 4.176 | 3.161 | 0.76 | 0.76 | 109 | 158 | same (0) |
| win/win_upper250000 | 0.241 | 0.346 | 0.031 | 0.392 | 0.492 | 1.32 | 1.26 | 151 | 347 | same (166669) |
| sg/sg_d1000_parsize10000_sibsize2000 | 0.006 | 0.011 | 0.001 | 6.257 | 6.629 | 1.06 | 1.06 | 382 | 569 | same (0) |
| win/win_upper500000 | 0.492 | 0.705 | 0.074 | 0.900 | 1.151 | 1.33 | 1.28 | 287 | 676 | same (333336) |
| sg/sg_d500_parsize20000_sibsize4000 | 0.016 | 0.019 | 0.002 | 14.646 | 10.460 | 0.71 | 0.71 | 113 | 158 | same (0) |
| win/win_upper1000000 | 0.972 | 1.443 | 0.179 | 1.956 | 2.441 | 1.32 | 1.25 | 560 | 1334 | same (666669) |

## nonstratified-negation

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| win/win_upper50000 | 0.026 | 0.036 | 0.003 | 0.048 | 0.123 | 2.18 | 2.56 | 83 | 132 | same (50000) |
| magicset/ms_d1000_relsize10000 | 0.015 | 0.018 | 0.001 | 0.295 | 0.936 | 3.08 | 3.17 | 406 | 311 | same (0) |
| win/win_upper100000 | 0.050 | 0.071 | 0.006 | 0.092 | 0.259 | 2.35 | 2.81 | 156 | 246 | same (100000) |
| magicset/ms_d1000_relsize50000 | 0.053 | 0.071 | 0.005 | 0.314 | 0.987 | 2.91 | 3.14 | 409 | 334 | same (0) |
| win/win_upper250000 | 0.122 | 0.178 | 0.019 | 0.231 | 0.676 | 2.42 | 2.93 | 376 | 577 | same (250000) |
| magicset/ms_d5000_relsize100000 | 0.122 | 0.146 | 0.012 | 8.098 | 24.960 | 3.05 | 3.08 | 12313 | 7028 | same (0) |
| win/win_upper500000 | 0.245 | 0.369 | 0.047 | 0.479 | 1.466 | 2.54 | 3.06 | 746 | 1135 | same (500000) |
| magicset/ms_d1000_relsize250000 | 0.259 | 0.334 | 0.034 | 0.405 | 1.212 | 2.32 | 2.99 | 428 | 432 | same (0) |
| win/win_upper1000000 | 0.482 | 0.748 | 0.120 | 0.982 | 2.924 | 2.50 | 2.98 | 1486 | 2251 | same (1000000) |
| magicset/ms_d5000_relsize500000 | 0.532 | 0.688 | 0.081 | 8.322 | 26.478 | 3.07 | 3.18 | 12347 | 7218 | same (0) |

## compound-terms

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| queens/queens8 | - | - | 0.000 | 0.001 | 0.001 | - | - | 19 | 20 | same (92) |
| puzzle16/steps14 | - | - | 0.000 | 0.985 | 0.357 | 0.36 | 0.36 | 35 | 29 | - |
| bitrev/length16 | - | - | 0.000 | 1.562 | 0.472 | 0.30 | 0.30 | 84 | 139 | same (65536) |
| queens/queens10 | - | - | 0.000 | 0.026 | 0.035 | 1.34 | 1.34 | 19 | 20 | same (724) |
| puzzle16/steps16 | - | - | 0.000 | 1.727 | 0.609 | 0.35 | 0.35 | 50 | 34 | - |
| bitrev/length17 | - | - | 0.000 | 3.884 | 1.043 | 0.27 | 0.27 | 154 | 259 | same (131072) |
| queens/queens12 | - | - | 0.000 | 0.808 | 1.083 | 1.34 | 1.34 | 19 | 20 | same (14200) |
| puzzle16/steps18 | - | - | 0.000 | 3.574 | 1.163 | 0.33 | 0.33 | 82 | 48 | - |
| bitrev/length18 | - | - | 0.000 | 10.874 | 2.317 | 0.21 | 0.21 | 314 | 499 | same (262144) |
| queens/queens14 | - | - | 0.000 | 30.661 | 42.445 | 1.38 | 1.38 | 19 | 20 | same (365596) |
| puzzle16/steps20 | - | - | 0.000 | 6.079 | 2.012 | 0.33 | 0.33 | 124 | 71 | - |
| bitrev/length19 | - | - | 0.000 | 30.062 | 4.925 | 0.16 | 0.16 | 614 | 980 | same (524288) |
| puzzle16/steps22 | - | - | 0.000 | 13.669 | 4.407 | 0.32 | 0.32 | 248 | 128 | - |
| bitrev/length20 | - | - | 0.000 | 67.234 | 10.638 | 0.16 | 0.16 | 1181 | 1942 | same (1048576) |

## indexing

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| test/upper50000_pattern(1,i) | 0.244 | 0.011 | 0.000 | 219.698 | 0.021 | 0.00 | 0.00 | 25 | 30 | - |
| test/upper50000_pattern(i,1) | 0.250 | 0.010 | 0.000 | 0.068 | 0.020 | 0.09 | - | 25 | 30 | - |
| test/upper50000_pattern(i,i) | 0.243 | 0.011 | 0.000 | 0.068 | 0.021 | 0.11 | 0.31 | 24 | 32 | - |
| test/upper100000_pattern(1,i) | 0.561 | 0.021 | 0.000 | timeout | 0.043 | - | - | 29 | 42 | - |
| test/upper100000_pattern(i,1) | 0.496 | 0.021 | 0.000 | 0.153 | 0.041 | 0.10 | 0.27 | 31 | 42 | - |
| test/upper100000_pattern(i,i) | 0.492 | 0.022 | 0.000 | 0.154 | 0.045 | 0.11 | 0.29 | 31 | 46 | - |
| test/upper250000_pattern(1,i) | 1.349 | 0.054 | 0.000 | timeout | 0.145 | - | - | 47 | 74 | - |
| test/upper250000_pattern(i,1) | 1.268 | 0.053 | 0.000 | 0.438 | 0.137 | 0.11 | 0.31 | 52 | 74 | - |
| test/upper250000_pattern(i,i) | 1.247 | 0.058 | 0.000 | 0.429 | 0.152 | 0.13 | 0.35 | 52 | 82 | - |
| test/upper500000_pattern(1,i) | 2.782 | 0.106 | 0.000 | timeout | 0.346 | - | - | 63 | 130 | - |
| test/upper500000_pattern(i,1) | 2.460 | 0.106 | 0.000 | 1.104 | 0.316 | 0.12 | 0.29 | 93 | 130 | - |
| test/upper500000_pattern(i,i) | 2.444 | 0.117 | 0.000 | 1.090 | 0.350 | 0.13 | 0.32 | 94 | 146 | - |
| test/upper1000000_pattern(1,i) | 5.596 | 0.213 | 0.000 | timeout | 0.743 | - | - | 64 | 241 | - |
| test/upper1000000_pattern(i,1) | 4.836 | 0.211 | 0.000 | 3.192 | 0.694 | 0.11 | 0.22 | 164 | 241 | - |
| test/upper1000000_pattern(i,i) | 4.901 | 0.234 | 0.000 | 3.128 | 0.786 | 0.13 | 0.25 | 164 | 273 | - |

## wordnet

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| SameSynset | 0.166 | 0.244 | 0.014 | 0.072 | 0.054 | 1.25 | 0.75 | 61 | 89 | same (558996) |
| AllGlosses | 0.339 | 0.352 | 0.008 | 0.047 | 0.039 | 1.01 | 0.83 | 89 | 114 | same (223716) |
| AllDirectHypernyms | 0.221 | 0.307 | 0.020 | 0.081 | 0.060 | 1.22 | 0.74 | 78 | 108 | same (329402) |
| AllHypernyms | 0.220 | 0.306 | 0.020 | 0.369 | 0.305 | 1.03 | 0.83 | 154 | 201 | same (2323413) |
| AllDirectHyponyms | 0.216 | 0.307 | 0.020 | 0.123 | 0.073 | 1.13 | 0.60 | 78 | 105 | same (329402) |
| AllHyponyms | 0.216 | 0.307 | 0.019 | 0.611 | 0.383 | 0.84 | 0.63 | 135 | 189 | same (2323413) |
| AllDirectMeronyms | 0.184 | 0.250 | 0.015 | 0.039 | 0.034 | 1.27 | 0.86 | 64 | 91 | same (60486) |
| AllMeronyms | 0.169 | 0.249 | 0.015 | 0.119 | 0.117 | 1.26 | 0.98 | 88 | 116 | same (487501) |
| AllDirectHolonyms | 0.174 | 0.250 | 0.015 | 0.030 | 0.029 | 1.37 | 0.97 | 64 | 92 | same (60486) |
| AllHolonyms | 0.178 | 0.257 | 0.015 | 0.083 | 0.111 | 1.40 | 1.34 | 93 | 122 | same (487501) |
| AllDirectTroponyms | 0.169 | 0.241 | 0.015 | 0.013 | 0.023 | 1.45 | - | 61 | 89 | same (2352) |
| AllTroponyms | 0.166 | 0.242 | 0.014 | 0.028 | 0.075 | 1.63 | 2.69 | 86 | 114 | same (2653) |
| AllDirectAdjectiveClusters | 0.177 | 0.256 | 0.015 | 0.040 | 0.034 | 1.33 | 0.84 | 65 | 93 | same (50746) |
| AllAdjectiveClusters | 0.176 | 0.260 | 0.015 | 0.137 | 0.142 | 1.27 | 1.03 | 100 | 129 | same (688452) |
| AllAntonyms | 0.169 | 0.261 | 0.025 | 0.028 | 0.024 | 1.44 | 0.86 | 63 | 89 | same (12949) |

## lubm

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| query1 | 1.582 | 1.115 | 0.000 | 0.000 | 0.022 | 0.72 | - | 195 | 248 | same (4) |
| query2 | 1.600 | 1.114 | 0.000 | 0.032 | 0.071 | 0.73 | 2.22 | 216 | 286 | same (28) |
| query9 | 1.604 | 1.113 | 0.000 | 0.039 | 0.091 | 0.73 | 2.34 | 200 | 280 | same (2540) |
