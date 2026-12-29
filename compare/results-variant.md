# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-133-gabefe109b, PGO build
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Tabling: variant
- Runs: 3 per engine, 1 case(s) at a time, one core each, after screening 6 in parallel
- Limits: 600 s, 16 GB
- Load at start: 2.3
- Data seed: 1

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. XSB creates indexes while loading. SWI-Prolog normally does so when a query first needs them. Here, it creates the indexes the query needs at the end of loading: "index SWI" is the part of "load SWI" this takes. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 61 | 61 | 0.49 | 0.81 | 0 | 0 | 0 |
| large-joins | 39 | 29 | 0.84 | 0.62 | 10 | 9 | 0 |
| stratified-negation | 10 | 10 | 1.26 | 1.37 | 0 | 0 | 0 |
| nonstratified-negation | 10 | 10 | 4.03 | 4.93 | 0 | 0 | 0 |
| compound-terms | 14 | 13 | 0.40 | 0.40 | 0 | 0 | 0 |
| indexing | 15 | 11 | 0.06 | 0.29 | 4 | 0 | 0 |
| wordnet | 15 | 15 | 1.28 | 1.05 | 0 | 0 | 0 |
| lubm | 3 | 3 | 0.72 | 2.69 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 152 compared cases: **0.62**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc/tc_d1000_parsize50000_cyc | 0.032 | 0.035 | 0.002 | 5.157 | 3.327 | 0.65 | 0.65 | 127 | 177 | same (1000000) |
| tc_bf/tc_d1000_parsize50000_cyc | 0.034 | 0.034 | 0.002 | 1.615 | 1.114 | 0.70 | 0.69 | 86 | 127 | same (1000) |
| tc_fb/tc_d1000_parsize50000_cyc | 0.034 | 0.038 | 0.005 | 0.003 | 0.006 | 1.17 | - | 23 | 33 | same (1000) |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 2.103 | 1.524 | 0.73 | 0.72 | 40 | 59 | same (250000) |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 0.932 | 0.757 | 0.82 | 0.81 | 31 | 43 | same (500) |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 0.004 | 0.007 | 0.001 | 1.241 | 0.867 | 0.70 | 0.70 | 31 | 50 | same (500) |
| tc/tc_d1000_parsize50000_nocyc | 0.053 | 0.034 | 0.002 | 0.871 | 1.086 | 1.21 | 1.25 | 68 | 87 | same (469825) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.055 | 0.034 | 0.001 | 0.322 | 0.258 | 0.77 | 0.80 | 41 | 48 | same (972) |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.053 | 0.038 | 0.006 | 0.005 | 0.006 | 0.76 | - | 23 | 33 | same (0) |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 1.200 | 0.821 | 0.69 | 0.68 | 34 | 43 | same (198760) |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.004 | 0.007 | 0.000 | 0.403 | 0.273 | 0.69 | 0.68 | 23 | 28 | same (455) |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.001 | 0.834 | 0.424 | 0.51 | 0.51 | 24 | 30 | same (448) |
| wine | 0.001 | 0.004 | 0.000 | 9.551 | 66.980 | 7.01 | 7.01 | 8293 | 11906 | same (89) |
| tc/tc_d1000_parsize250000_cyc | 0.806 | 0.164 | 0.012 | 27.405 | 15.061 | 0.54 | 0.55 | 212 | 254 | same (1000000) |
| tc_bf/tc_d1000_parsize250000_cyc | 0.814 | 0.163 | 0.011 | 7.990 | 4.504 | 0.53 | 0.56 | 167 | 212 | same (1000) |
| tc_fb/tc_d1000_parsize250000_cyc | 0.792 | 0.191 | 0.040 | 0.023 | 0.026 | 0.27 | 1.15 | 53 | 85 | same (1000) |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 3.268 | 2.536 | 0.78 | 0.78 | 113 | 150 | same (1000000) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 0.004 | 0.007 | 0.000 | 1.364 | 1.321 | 0.97 | 0.97 | 72 | 103 | same (1000) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.001 | 1.911 | 1.563 | 0.82 | 0.82 | 73 | 111 | same (1000) |
| tc/tc_d1000_parsize250000_nocyc | 1.508 | 0.163 | 0.012 | 6.049 | 7.685 | 1.04 | 1.27 | 101 | 128 | same (497620) |
| tc_bf/tc_d1000_parsize250000_nocyc | 1.497 | 0.162 | 0.011 | 2.029 | 1.403 | 0.44 | 0.69 | 73 | 82 | same (993) |
| tc_fb/tc_d1000_parsize250000_nocyc | 1.478 | 0.192 | 0.041 | 0.036 | 0.073 | 0.17 | 2.03 | 53 | 85 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.837 | 0.595 | 0.72 | 0.71 | 65 | 84 | same (532318) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.037 | 0.027 | 0.88 | 0.74 | 20 | 26 | same (781) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.001 | 0.558 | 0.282 | 0.51 | 0.50 | 35 | 46 | same (751) |
| tc/tc_d1000_parsize500000_cyc | 8.197 | 0.326 | 0.023 | 56.361 | 31.141 | 0.49 | 0.55 | 312 | 356 | same (1000000) |
| tc_bf/tc_d1000_parsize500000_cyc | 8.701 | 0.324 | 0.023 | 16.281 | 8.827 | 0.36 | 0.54 | 264 | 307 | same (1000) |
| tc_fb/tc_d1000_parsize500000_cyc | 8.029 | 0.396 | 0.095 | 0.050 | 0.053 | 0.06 | 1.07 | 91 | 150 | same (1000) |
| sg/sg_d500_parsize10000_sibsize2000_cyc | 0.007 | 0.011 | 0.001 | 7.001 | 5.053 | 0.72 | 0.72 | 42 | 62 | same (250000) |
| sg_bf/sg_d500_parsize10000_sibsize2000_cyc | 0.005 | 0.011 | 0.001 | 3.218 | 2.348 | 0.73 | 0.73 | 32 | 46 | same (500) |
| sg_fb/sg_d500_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 4.094 | 2.608 | 0.64 | 0.64 | 32 | 53 | same (500) |
| tc/tc_d1000_parsize500000_nocyc | 16.403 | 0.325 | 0.024 | 15.482 | 17.685 | 0.56 | 1.14 | 140 | 171 | same (499600) |
| tc_bf/tc_d1000_parsize500000_nocyc | 16.190 | 0.323 | 0.024 | 4.323 | 2.877 | 0.16 | 0.67 | 112 | 125 | same (1000) |
| tc_fb/tc_d1000_parsize500000_nocyc | 16.502 | 0.401 | 0.099 | 0.105 | 0.184 | 0.04 | 1.75 | 91 | 150 | same (1) |
| sg/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 6.299 | 5.020 | 0.80 | 0.80 | 39 | 47 | same (232327) |
| sg_bf/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 2.352 | 1.843 | 0.79 | 0.78 | 25 | 30 | same (487) |
| sg_fb/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 4.255 | 2.438 | 0.57 | 0.57 | 26 | 32 | same (484) |
| tc/tc_d2000_parsize500000_cyc | 3.873 | 0.330 | 0.023 | 128.927 | 60.905 | 0.46 | 0.47 | 601 | 714 | same (4000000) |
| tc_bf/tc_d2000_parsize500000_cyc | 3.829 | 0.332 | 0.023 | 43.124 | 19.763 | 0.43 | 0.46 | 432 | 539 | same (2000) |
| tc_fb/tc_d2000_parsize500000_cyc | 3.978 | 0.401 | 0.093 | 0.051 | 0.059 | 0.11 | 1.16 | 92 | 151 | same (2000) |
| sg/sg_d1000_parsize10000_sibsize2000_cyc | 0.005 | 0.011 | 0.001 | 9.742 | 7.210 | 0.74 | 0.74 | 114 | 152 | same (1000000) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 4.149 | 3.400 | 0.82 | 0.82 | 74 | 105 | same (1000) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_cyc | 0.005 | 0.011 | 0.001 | 5.638 | 3.858 | 0.69 | 0.68 | 74 | 114 | same (1000) |
| tc/tc_d2000_parsize500000_nocyc | 8.253 | 0.331 | 0.024 | 30.994 | 55.374 | 1.42 | 1.79 | 284 | 354 | same (1983920) |
| tc_bf/tc_d2000_parsize500000_nocyc | 8.401 | 0.331 | 0.024 | 9.038 | 5.820 | 0.35 | 0.64 | 173 | 186 | same (1995) |
| tc_fb/tc_d2000_parsize500000_nocyc | 8.232 | 0.401 | 0.094 | 0.104 | 0.187 | 0.07 | 1.80 | 91 | 151 | same (0) |
| sg/sg_d1000_parsize10000_sibsize2000_nocyc | 0.006 | 0.011 | 0.001 | 5.357 | 4.192 | 0.78 | 0.78 | 89 | 110 | same (768570) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_nocyc | 0.006 | 0.011 | 0.001 | 1.343 | 1.017 | 0.76 | 0.76 | 40 | 48 | same (912) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_nocyc | 0.006 | 0.011 | 0.001 | 3.382 | 1.900 | 0.56 | 0.56 | 47 | 57 | same (895) |
| tc/tc_d2000_parsize1000000_cyc | 34.333 | 0.673 | 0.047 | 264.207 | 118.050 | 0.40 | 0.45 | 810 | 841 | unchecked (xsb timeout) |
| tc_bf/tc_d2000_parsize1000000_cyc | 34.452 | 0.660 | 0.047 | 88.592 | 35.560 | 0.29 | 0.40 | 633 | 731 | same (2000) |
| tc_fb/tc_d2000_parsize1000000_cyc | 34.557 | 0.839 | 0.222 | 0.104 | 0.114 | 0.03 | 1.10 | 168 | 282 | same (2000) |
| sg/sg_d500_parsize20000_sibsize4000_cyc | 0.015 | 0.019 | 0.002 | 25.681 | 18.178 | 0.71 | 0.71 | 46 | 68 | same (250000) |
| sg_bf/sg_d500_parsize20000_sibsize4000_cyc | 0.014 | 0.019 | 0.001 | 11.644 | 8.191 | 0.70 | 0.70 | 36 | 52 | same (500) |
| sg_fb/sg_d500_parsize20000_sibsize4000_cyc | 0.015 | 0.020 | 0.002 | 14.650 | 8.602 | 0.59 | 0.59 | 36 | 60 | same (500) |
| tc/tc_d2000_parsize1000000_nocyc | 64.549 | 0.657 | 0.049 | 89.124 | 123.791 | 0.81 | 1.39 | 361 | 446 | same (1994948) |
| tc_bf/tc_d2000_parsize1000000_nocyc | 64.207 | 0.655 | 0.049 | 21.421 | 11.814 | 0.15 | 0.55 | 250 | 271 | same (1999) |
| tc_fb/tc_d2000_parsize1000000_nocyc | 64.919 | 0.845 | 0.230 | 0.229 | 0.413 | 0.02 | 1.81 | 168 | 282 | same (0) |
| sg/sg_d500_parsize20000_sibsize4000_nocyc | 0.020 | 0.019 | 0.002 | 25.131 | 23.320 | 0.93 | 0.93 | 42 | 50 | same (240424) |
| sg_bf/sg_d500_parsize20000_sibsize4000_nocyc | 0.020 | 0.019 | 0.002 | 11.466 | 10.489 | 0.91 | 0.91 | 28 | 33 | same (493) |
| sg_fb/sg_d500_parsize20000_sibsize4000_nocyc | 0.018 | 0.020 | 0.003 | 16.779 | 11.212 | 0.67 | 0.67 | 28 | 35 | same (490) |

## large-joins

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.001 | 4.749 | 3.944 | 0.83 | 0.83 | 76 | 98 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 0.102 | 0.115 | 1.18 | 1.13 | 57 | 92 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.022 | 0.033 | 0.000 | 0.008 | 0.010 | 1.39 | - | 27 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.023 | 0.034 | 0.001 | 0.004 | 0.005 | 1.44 | - | 21 | 27 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.023 | 0.034 | 0.001 | 0.000 | 0.001 | 1.50 | - | 21 | 26 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.023 | 0.033 | 0.001 | 0.000 | 0.001 | 1.47 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.024 | 0.035 | 0.002 | 1.649 | 0.508 | 0.32 | 0.31 | 21 | 27 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.021 | 0.035 | 0.001 | 0.018 | 0.005 | 1.03 | - | 21 | 27 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 0.002 | 0.001 | 1.39 | - | 21 | 26 | same (92) |
| join_duplicate_a/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.001 | 15.967 | 10.848 | 0.68 | 0.68 | 21 | 26 | unchecked (xsb timeout) |
| join_duplicate_b1/d1000_relsize10000_cyc | 0.023 | 0.033 | 0.001 | 0.165 | 0.107 | 0.74 | 0.65 | 21 | 26 | same (4999710) |
| join_duplicate_b2/d1000_relsize10000_cyc | 0.023 | 0.032 | 0.000 | 0.016 | 0.010 | 1.09 | - | 21 | 25 | same (499985) |
| join2 | - | - | 0.000 | 0.518 | 0.592 | 1.14 | 1.14 | 228 | 336 | same (12380495) |
| dblp | 2.614 | 2.934 | 0.514 | 0.734 | 0.366 | 0.98 | 0.50 | 409 | 776 | same (4035) |
| mondial | 0.191 | 0.077 | 0.003 | 0.001 | 0.008 | 0.44 | - | 48 | 37 | same (888) |
| join_a/d1000_relsize50000_cyc | 0.161 | 0.167 | - | timeout | timeout | - | - | 101 | 130 | - |
| join_b1/d1000_relsize50000_cyc | 0.137 | 0.154 | 0.003 | 5.943 | 5.105 | 0.87 | 0.86 | 101 | 127 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.136 | 0.152 | 0.001 | 0.319 | 0.232 | 0.84 | 0.73 | 97 | 136 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.134 | 0.160 | 0.008 | 9.131 | 8.501 | 0.93 | 0.93 | 45 | 61 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.134 | 0.155 | 0.005 | 0.004 | 0.007 | 1.18 | - | 45 | 58 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.137 | 0.156 | 0.003 | 0.000 | 0.003 | 1.16 | - | 45 | 56 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.143 | 0.172 | - | timeout | timeout | - | - | 45 | 61 | - |
| join_fb_b1/d1000_relsize50000_cyc | 0.135 | 0.157 | 0.006 | 1.148 | 0.128 | 0.22 | 0.11 | 45 | 58 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.137 | 0.155 | 0.004 | 0.024 | 0.004 | 0.99 | - | 45 | 57 | same (944) |
| join_duplicate_a/d1000_relsize50000_cyc | 0.145 | 0.171 | - | timeout | timeout | - | - | 45 | 59 | - |
| join_duplicate_b1/d1000_relsize50000_cyc | 0.136 | 0.153 | 0.004 | 15.073 | 9.855 | 0.66 | 0.65 | 45 | 56 | unchecked (xsb timeout) |
| join_duplicate_b2/d1000_relsize50000_cyc | 0.138 | 0.150 | 0.001 | 0.308 | 0.211 | 0.81 | 0.68 | 45 | 55 | same (12500205) |
| join_a/d1000_relsize250000_cyc | 9.379 | 0.787 | - | timeout | timeout | - | - | 167 | 222 | - |
| join_b1/d1000_relsize250000_cyc | 9.630 | 0.810 | - | timeout | timeout | - | - | 223 | 278 | - |
| join_b2/d1000_relsize250000_cyc | 2.228 | 0.753 | 0.011 | 9.378 | 9.324 | 0.87 | 0.99 | 223 | 279 | same (1000000) |
| join_bf_a/d1000_relsize250000_cyc | 10.121 | 0.810 | - | timeout | timeout | - | - | 168 | 229 | - |
| join_bf_b1/d1000_relsize250000_cyc | 2.162 | 0.769 | 0.033 | 0.570 | 1.478 | 0.82 | 2.59 | 168 | 214 | same (1000) |
| join_bf_b2/d1000_relsize250000_cyc | 2.194 | 0.760 | 0.022 | 0.002 | 0.023 | 0.36 | - | 168 | 207 | same (1000) |
| join_fb_a/d1000_relsize250000_cyc | 8.933 | 0.829 | - | timeout | timeout | - | - | 167 | 230 | - |
| join_fb_b1/d1000_relsize250000_cyc | 8.950 | 0.776 | 0.038 | timeout | 8.502 | - | - | 168 | 215 | - |
| join_fb_b2/d1000_relsize250000_cyc | 2.178 | 0.764 | 0.026 | 1.008 | 0.023 | 0.25 | 0.02 | 168 | 207 | same (1000) |
| join_duplicate_a/d1000_relsize250000_cyc | 8.841 | 0.769 | - | timeout | timeout | - | - | 167 | 222 | - |
| join_duplicate_b1/d1000_relsize250000_cyc | 8.962 | 0.818 | - | timeout | timeout | - | - | 167 | 206 | - |
| join_duplicate_b2/d1000_relsize250000_cyc | 2.201 | 0.750 | 0.012 | 9.426 | 20.425 | 1.82 | 2.17 | 167 | 199 | same (312499575) |

## stratified-negation

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| sg/sg_d500_parsize5000_sibsize1000 | 0.003 | 0.007 | 0.001 | 2.293 | 1.911 | 0.84 | 0.83 | 99 | 173 | same (0) |
| win/win_upper50000 | 0.049 | 0.069 | 0.004 | 0.046 | 0.131 | 2.12 | 2.85 | 42 | 93 | same (33336) |
| sg/sg_d1000_parsize5000_sibsize1000 | 0.003 | 0.007 | 0.001 | 3.925 | 4.265 | 1.09 | 1.09 | 344 | 604 | same (0) |
| win/win_upper100000 | 0.098 | 0.139 | 0.011 | 0.115 | 0.296 | 2.03 | 2.58 | 69 | 168 | same (66670) |
| sg/sg_d500_parsize10000_sibsize2000 | 0.006 | 0.011 | 0.001 | 7.358 | 5.560 | 0.76 | 0.76 | 100 | 172 | same (0) |
| win/win_upper250000 | 0.252 | 0.350 | 0.031 | 0.395 | 0.795 | 1.77 | 2.01 | 151 | 388 | same (166669) |
| sg/sg_d1000_parsize10000_sibsize2000 | 0.006 | 0.011 | 0.001 | 10.575 | 9.476 | 0.90 | 0.90 | 346 | 609 | same (0) |
| win/win_upper500000 | 0.486 | 0.711 | 0.074 | 0.892 | 1.729 | 1.76 | 1.94 | 287 | 757 | same (333336) |
| sg/sg_d500_parsize20000_sibsize4000 | 0.013 | 0.020 | 0.002 | 25.922 | 18.521 | 0.71 | 0.71 | 104 | 177 | same (0) |
| win/win_upper1000000 | 0.990 | 1.453 | 0.180 | 1.951 | 3.576 | 1.72 | 1.83 | 560 | 1497 | same (666669) |

## nonstratified-negation

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| win/win_upper50000 | 0.023 | 0.037 | 0.003 | 0.048 | 0.263 | 4.06 | 5.48 | 83 | 293 | same (50000) |
| magicset/ms_d1000_relsize10000 | 0.014 | 0.018 | 0.001 | 0.302 | 1.136 | 3.65 | 3.76 | 406 | 312 | same (0) |
| win/win_upper100000 | 0.050 | 0.071 | 0.007 | 0.090 | 0.568 | 4.56 | 6.31 | 156 | 561 | same (100000) |
| magicset/ms_d1000_relsize50000 | 0.051 | 0.068 | 0.005 | 0.317 | 1.180 | 3.42 | 3.72 | 409 | 335 | same (0) |
| win/win_upper250000 | 0.122 | 0.181 | 0.019 | 0.232 | 1.616 | 5.07 | 6.96 | 376 | 1470 | same (250000) |
| magicset/ms_d5000_relsize100000 | 0.125 | 0.144 | 0.011 | 8.028 | 30.168 | 3.72 | 3.76 | 12313 | 7044 | same (0) |
| win/win_upper500000 | 0.248 | 0.368 | 0.049 | 0.482 | 3.319 | 5.05 | 6.89 | 746 | 2903 | same (500000) |
| magicset/ms_d1000_relsize250000 | 0.256 | 0.328 | 0.032 | 0.400 | 1.474 | 2.74 | 3.68 | 428 | 434 | same (0) |
| win/win_upper1000000 | 0.484 | 0.757 | 0.121 | 1.001 | 6.831 | 5.09 | 6.82 | 1486 | 5828 | same (1000000) |
| magicset/ms_d5000_relsize500000 | 0.540 | 0.676 | 0.075 | 8.277 | 32.056 | 3.71 | 3.87 | 12347 | 7234 | same (0) |

## compound-terms

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| queens/queens8 | - | - | 0.000 | 0.001 | 0.001 | - | - | 19 | 19 | same (92) |
| puzzle16/steps14 | - | - | 0.000 | 0.976 | 0.356 | 0.36 | 0.36 | 35 | 29 | - |
| bitrev/length16 | - | - | 0.000 | 1.540 | 0.513 | 0.33 | 0.33 | 84 | 156 | same (65536) |
| queens/queens10 | - | - | 0.000 | 0.026 | 0.034 | 1.33 | 1.33 | 19 | 19 | same (724) |
| puzzle16/steps16 | - | - | 0.000 | 1.720 | 0.603 | 0.35 | 0.35 | 50 | 34 | - |
| bitrev/length17 | - | - | 0.000 | 3.893 | 1.148 | 0.29 | 0.29 | 154 | 294 | same (131072) |
| queens/queens12 | - | - | 0.000 | 0.801 | 1.072 | 1.34 | 1.34 | 19 | 19 | same (14200) |
| puzzle16/steps18 | - | - | 0.000 | 3.515 | 1.169 | 0.33 | 0.33 | 82 | 48 | - |
| bitrev/length18 | - | - | 0.000 | 10.857 | 2.526 | 0.23 | 0.23 | 314 | 570 | same (262144) |
| queens/queens14 | - | - | 0.000 | 30.528 | 41.780 | 1.37 | 1.37 | 19 | 19 | same (365596) |
| puzzle16/steps20 | - | - | 0.000 | 5.999 | 2.001 | 0.33 | 0.33 | 124 | 71 | - |
| bitrev/length19 | - | - | 0.000 | 29.921 | 5.323 | 0.18 | 0.18 | 614 | 1119 | same (524288) |
| puzzle16/steps22 | - | - | 0.000 | 13.754 | 4.369 | 0.32 | 0.32 | 248 | 128 | - |
| bitrev/length20 | - | - | 0.000 | 67.029 | 11.218 | 0.17 | 0.17 | 1181 | 2218 | same (1048576) |

## indexing

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| test/upper50000_pattern(1,i) | 0.245 | 0.011 | 0.000 | 219.053 | 0.020 | 0.00 | - | 25 | 30 | - |
| test/upper50000_pattern(i,1) | 0.244 | 0.011 | 0.000 | 0.065 | 0.019 | 0.10 | - | 25 | 30 | - |
| test/upper50000_pattern(i,i) | 0.244 | 0.012 | 0.000 | 0.071 | 0.021 | 0.10 | 0.29 | 25 | 32 | - |
| test/upper100000_pattern(1,i) | 0.523 | 0.021 | 0.000 | timeout | 0.041 | - | - | 29 | 42 | - |
| test/upper100000_pattern(i,1) | 0.489 | 0.021 | 0.000 | 0.150 | 0.040 | 0.09 | 0.26 | 31 | 42 | - |
| test/upper100000_pattern(i,i) | 0.496 | 0.023 | 0.000 | 0.145 | 0.044 | 0.10 | 0.30 | 31 | 46 | - |
| test/upper250000_pattern(1,i) | 1.388 | 0.054 | 0.000 | timeout | 0.142 | - | - | 47 | 74 | - |
| test/upper250000_pattern(i,1) | 1.213 | 0.054 | 0.000 | 0.436 | 0.134 | 0.11 | 0.31 | 52 | 74 | - |
| test/upper250000_pattern(i,i) | 1.227 | 0.060 | 0.000 | 0.406 | 0.146 | 0.12 | 0.36 | 52 | 82 | - |
| test/upper500000_pattern(1,i) | 2.787 | 0.109 | 0.000 | timeout | 0.334 | - | - | 63 | 129 | - |
| test/upper500000_pattern(i,1) | 2.445 | 0.108 | 0.000 | 1.105 | 0.311 | 0.12 | 0.28 | 93 | 130 | - |
| test/upper500000_pattern(i,i) | 2.430 | 0.123 | 0.000 | 1.079 | 0.344 | 0.13 | 0.32 | 94 | 146 | - |
| test/upper1000000_pattern(1,i) | 5.322 | 0.215 | 0.000 | timeout | 0.731 | - | - | 63 | 241 | - |
| test/upper1000000_pattern(i,1) | 4.896 | 0.222 | 0.000 | 3.072 | 0.690 | 0.11 | 0.22 | 164 | 241 | - |
| test/upper1000000_pattern(i,i) | 4.818 | 0.242 | 0.000 | 3.073 | 0.781 | 0.13 | 0.25 | 164 | 273 | - |

## wordnet

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| SameSynset | 0.168 | 0.242 | 0.015 | 0.072 | 0.056 | 1.24 | 0.77 | 61 | 89 | same (558996) |
| AllGlosses | 0.343 | 0.351 | 0.008 | 0.048 | 0.039 | 1.00 | 0.81 | 89 | 114 | same (223716) |
| AllDirectHypernyms | 0.224 | 0.308 | 0.020 | 0.082 | 0.062 | 1.21 | 0.76 | 78 | 108 | same (329402) |
| AllHypernyms | 0.226 | 0.307 | 0.020 | 0.367 | 0.350 | 1.11 | 0.95 | 154 | 200 | same (2323413) |
| AllDirectHyponyms | 0.220 | 0.306 | 0.019 | 0.124 | 0.083 | 1.13 | 0.67 | 78 | 105 | same (329402) |
| AllHyponyms | 0.226 | 0.307 | 0.019 | 0.616 | 0.445 | 0.89 | 0.72 | 135 | 194 | same (2323413) |
| AllDirectMeronyms | 0.175 | 0.256 | 0.015 | 0.040 | 0.036 | 1.36 | 0.90 | 64 | 91 | same (60486) |
| AllMeronyms | 0.172 | 0.250 | 0.016 | 0.120 | 0.154 | 1.38 | 1.29 | 88 | 117 | same (487501) |
| AllDirectHolonyms | 0.181 | 0.250 | 0.015 | 0.030 | 0.032 | 1.33 | 1.05 | 64 | 91 | same (60486) |
| AllHolonyms | 0.175 | 0.251 | 0.015 | 0.086 | 0.143 | 1.53 | 1.66 | 93 | 122 | same (487501) |
| AllDirectTroponyms | 0.169 | 0.242 | 0.015 | 0.014 | 0.025 | 1.46 | - | 61 | 89 | same (2352) |
| AllTroponyms | 0.178 | 0.244 | 0.015 | 0.028 | 0.109 | 1.72 | 3.90 | 86 | 114 | same (2653) |
| AllDirectAdjectiveClusters | 0.186 | 0.255 | 0.016 | 0.040 | 0.036 | 1.29 | 0.89 | 65 | 93 | same (50746) |
| AllAdjectiveClusters | 0.184 | 0.257 | 0.016 | 0.135 | 0.198 | 1.41 | 1.47 | 100 | 129 | same (688452) |
| AllAntonyms | 0.165 | 0.260 | 0.026 | 0.027 | 0.024 | 1.47 | 0.89 | 63 | 89 | same (12949) |

## lubm

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| query1 | 1.610 | 1.099 | 0.000 | 0.000 | 0.020 | 0.69 | - | 196 | 241 | same (4) |
| query2 | 1.594 | 1.095 | 0.000 | 0.032 | 0.092 | 0.73 | 2.88 | 216 | 285 | same (28) |
| query9 | 1.598 | 1.101 | 0.000 | 0.039 | 0.098 | 0.73 | 2.51 | 200 | 282 | same (2540) |
