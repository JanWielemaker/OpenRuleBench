# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-160-ga9770cc00, PGO build
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Tabling: variant
- Runs: 3 per engine, 1 case(s) at a time, one core each, after screening 6 in parallel
- Limits: 600 s, 16 GB
- Load at start: 1.2
- Data seed: 1
- Results from an earlier run: XSB 121 of 167

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. XSB creates indexes while loading. SWI-Prolog normally does so when a query first needs them. Here, it creates the indexes the query needs at the end of loading: "index SWI" is the part of "load SWI" this takes. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 61 | 61 | 0.35 | 0.73 | 0 | 0 | 0 |
| large-joins | 39 | 39 | 0.72 | 0.55 | 0 | 0 | 0 |
| stratified-negation | 10 | 10 | 1.02 | 1.01 | 0 | 0 | 0 |
| nonstratified-negation | 10 | 10 | 2.61 | 2.98 | 0 | 0 | 0 |
| compound-terms | 14 | 13 | 0.39 | 0.39 | 0 | 0 | 0 |
| indexing | 15 | 11 | 0.06 | 0.13 | 4 | 0 | 0 |
| wordnet | 15 | 15 | 1.23 | 0.92 | 0 | 0 | 0 |
| lubm | 3 | 3 | 0.72 | 2.27 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 162 compared cases: **0.51**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc/tc_d1000_parsize50000_cyc | 0.032 | 0.035 | 0.002 | 5.157 | 3.087 | 0.60 | 0.60 | 127 | 177 | same (1000000) |
| tc_bf/tc_d1000_parsize50000_cyc | 0.034 | 0.034 | 0.002 | 0.002 | 0.002 | 1.01 | - | 22 | 28 | same (1000) |
| tc_fb/tc_d1000_parsize50000_cyc | 0.034 | 0.038 | 0.006 | 0.003 | 0.005 | 1.18 | - | 23 | 34 | same (1000) |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 2.103 | 1.302 | 0.62 | 0.62 | 40 | 58 | same (250000) |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 0.932 | 0.636 | 0.69 | 0.68 | 31 | 42 | same (500) |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 0.004 | 0.007 | 0.001 | 1.241 | 0.698 | 0.57 | 0.56 | 31 | 48 | same (500) |
| tc/tc_d1000_parsize50000_nocyc | 0.053 | 0.035 | 0.002 | 0.871 | 1.079 | 1.21 | 1.24 | 68 | 86 | same (469825) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.053 | 0.034 | 0.002 | 0.002 | 0.002 | 0.66 | - | 22 | 28 | same (972) |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.053 | 0.038 | 0.006 | 0.005 | 0.006 | 0.76 | - | 23 | 34 | same (0) |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 1.200 | 0.754 | 0.63 | 0.63 | 34 | 43 | same (198760) |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.004 | 0.007 | 0.000 | 0.403 | 0.249 | 0.63 | 0.62 | 23 | 28 | same (455) |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.001 | 0.834 | 0.376 | 0.46 | 0.45 | 24 | 30 | same (448) |
| wine | 0.001 | 0.004 | 0.000 | 9.551 | 61.542 | 6.44 | 6.44 | 8293 | 11636 | same (89) |
| tc/tc_d1000_parsize250000_cyc | 0.806 | 0.164 | 0.013 | 27.405 | 14.018 | 0.50 | 0.51 | 212 | 258 | same (1000000) |
| tc_bf/tc_d1000_parsize250000_cyc | 0.780 | 0.163 | 0.012 | 0.014 | 0.017 | 0.23 | - | 53 | 68 | same (1000) |
| tc_fb/tc_d1000_parsize250000_cyc | 0.792 | 0.193 | 0.041 | 0.023 | 0.026 | 0.27 | 1.15 | 53 | 93 | same (1000) |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 3.268 | 1.971 | 0.60 | 0.60 | 113 | 152 | same (1000000) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 0.004 | 0.007 | 0.000 | 1.364 | 0.896 | 0.66 | 0.66 | 72 | 100 | same (1000) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.001 | 1.911 | 1.114 | 0.59 | 0.58 | 73 | 110 | same (1000) |
| tc/tc_d1000_parsize250000_nocyc | 1.508 | 0.168 | 0.013 | 6.049 | 7.117 | 0.96 | 1.18 | 101 | 128 | same (497620) |
| tc_bf/tc_d1000_parsize250000_nocyc | 1.502 | 0.164 | 0.013 | 0.028 | 0.017 | 0.12 | - | 53 | 68 | same (993) |
| tc_fb/tc_d1000_parsize250000_nocyc | 1.478 | 0.194 | 0.042 | 0.036 | 0.034 | 0.15 | 0.95 | 53 | 92 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.837 | 0.548 | 0.66 | 0.65 | 65 | 84 | same (532318) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.037 | 0.024 | 0.80 | 0.66 | 20 | 26 | same (781) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.001 | 0.558 | 0.243 | 0.45 | 0.44 | 35 | 45 | same (751) |
| tc/tc_d1000_parsize500000_cyc | 8.197 | 0.328 | 0.027 | 56.361 | 29.702 | 0.46 | 0.53 | 312 | 366 | same (1000000) |
| tc_bf/tc_d1000_parsize500000_cyc | 8.502 | 0.328 | 0.026 | 0.039 | 0.037 | 0.04 | 0.94 | 91 | 118 | same (1000) |
| tc_fb/tc_d1000_parsize500000_cyc | 8.029 | 0.395 | 0.095 | 0.050 | 0.052 | 0.06 | 1.05 | 91 | 165 | same (1000) |
| sg/sg_d500_parsize10000_sibsize2000_cyc | 0.007 | 0.011 | 0.001 | 7.001 | 4.883 | 0.70 | 0.70 | 42 | 61 | same (250000) |
| sg_bf/sg_d500_parsize10000_sibsize2000_cyc | 0.005 | 0.011 | 0.001 | 3.218 | 2.358 | 0.73 | 0.73 | 32 | 45 | same (500) |
| sg_fb/sg_d500_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 4.094 | 2.527 | 0.62 | 0.62 | 32 | 51 | same (500) |
| tc/tc_d1000_parsize500000_nocyc | 16.403 | 0.327 | 0.028 | 15.482 | 16.274 | 0.52 | 1.05 | 140 | 171 | same (499600) |
| tc_bf/tc_d1000_parsize500000_nocyc | 16.694 | 0.332 | 0.028 | 0.088 | 0.038 | 0.02 | 0.43 | 91 | 118 | same (1000) |
| tc_fb/tc_d1000_parsize500000_nocyc | 16.502 | 0.397 | 0.098 | 0.105 | 0.075 | 0.03 | 0.71 | 91 | 166 | same (1) |
| sg/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 6.299 | 4.152 | 0.66 | 0.66 | 39 | 47 | same (232327) |
| sg_bf/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 2.352 | 1.499 | 0.64 | 0.64 | 25 | 30 | same (487) |
| sg_fb/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 4.255 | 1.977 | 0.47 | 0.46 | 26 | 32 | same (484) |
| tc/tc_d2000_parsize500000_cyc | 3.873 | 0.334 | 0.027 | 128.927 | 58.544 | 0.44 | 0.45 | 601 | 700 | same (4000000) |
| tc_bf/tc_d2000_parsize500000_cyc | 4.051 | 0.340 | 0.026 | 0.027 | 0.039 | 0.09 | 1.43 | 91 | 118 | same (2000) |
| tc_fb/tc_d2000_parsize500000_cyc | 3.978 | 0.413 | 0.095 | 0.051 | 0.059 | 0.12 | 1.15 | 92 | 165 | same (2000) |
| sg/sg_d1000_parsize10000_sibsize2000_cyc | 0.005 | 0.011 | 0.001 | 9.742 | 6.269 | 0.64 | 0.64 | 114 | 155 | same (1000000) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 4.149 | 3.033 | 0.73 | 0.73 | 74 | 102 | same (1000) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_cyc | 0.005 | 0.011 | 0.001 | 5.638 | 3.363 | 0.60 | 0.60 | 74 | 113 | same (1000) |
| tc/tc_d2000_parsize500000_nocyc | 8.253 | 0.333 | 0.027 | 30.994 | 53.533 | 1.37 | 1.73 | 284 | 353 | same (1983920) |
| tc_bf/tc_d2000_parsize500000_nocyc | 8.321 | 0.337 | 0.027 | 0.085 | 0.039 | 0.04 | 0.46 | 91 | 118 | same (1995) |
| tc_fb/tc_d2000_parsize500000_nocyc | 8.232 | 0.406 | 0.098 | 0.104 | 0.080 | 0.06 | 0.77 | 91 | 166 | same (0) |
| sg/sg_d1000_parsize10000_sibsize2000_nocyc | 0.006 | 0.011 | 0.001 | 5.357 | 3.592 | 0.67 | 0.67 | 89 | 110 | same (768570) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_nocyc | 0.006 | 0.011 | 0.001 | 1.343 | 0.850 | 0.64 | 0.63 | 40 | 48 | same (912) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_nocyc | 0.006 | 0.011 | 0.001 | 3.382 | 1.565 | 0.47 | 0.46 | 47 | 57 | same (895) |
| tc/tc_d2000_parsize1000000_cyc | 34.333 | 0.669 | 0.054 | 264.207 | 114.675 | 0.39 | 0.43 | 810 | 871 | unchecked (xsb timeout) |
| tc_bf/tc_d2000_parsize1000000_cyc | 34.776 | 0.671 | 0.054 | 0.060 | 0.080 | 0.02 | 1.34 | 167 | 218 | same (2000) |
| tc_fb/tc_d2000_parsize1000000_cyc | 34.557 | 0.839 | 0.227 | 0.104 | 0.112 | 0.03 | 1.08 | 168 | 312 | same (2000) |
| sg/sg_d500_parsize20000_sibsize4000_cyc | 0.015 | 0.019 | 0.002 | 25.681 | 18.901 | 0.74 | 0.74 | 46 | 66 | same (250000) |
| sg_bf/sg_d500_parsize20000_sibsize4000_cyc | 0.014 | 0.019 | 0.002 | 11.644 | 8.987 | 0.77 | 0.77 | 36 | 51 | same (500) |
| sg_fb/sg_d500_parsize20000_sibsize4000_cyc | 0.015 | 0.020 | 0.003 | 14.650 | 9.128 | 0.62 | 0.62 | 36 | 58 | same (500) |
| tc/tc_d2000_parsize1000000_nocyc | 64.549 | 0.668 | 0.055 | 89.124 | 119.721 | 0.78 | 1.34 | 361 | 446 | same (1994948) |
| tc_bf/tc_d2000_parsize1000000_nocyc | 64.285 | 0.666 | 0.055 | 0.177 | 0.079 | 0.01 | 0.45 | 167 | 218 | same (1999) |
| tc_fb/tc_d2000_parsize1000000_nocyc | 64.919 | 0.838 | 0.231 | 0.229 | 0.162 | 0.02 | 0.71 | 168 | 312 | same (0) |
| sg/sg_d500_parsize20000_sibsize4000_nocyc | 0.020 | 0.019 | 0.002 | 25.131 | 16.827 | 0.67 | 0.67 | 42 | 50 | same (240424) |
| sg_bf/sg_d500_parsize20000_sibsize4000_nocyc | 0.020 | 0.019 | 0.002 | 11.466 | 7.492 | 0.65 | 0.65 | 28 | 33 | same (493) |
| sg_fb/sg_d500_parsize20000_sibsize4000_nocyc | 0.018 | 0.020 | 0.003 | 16.779 | 8.036 | 0.48 | 0.48 | 28 | 35 | same (490) |

## large-joins

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.001 | 2.385 | 1.210 | 0.52 | 0.51 | 112 | 164 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.001 | 0.079 | 0.071 | 1.03 | 0.89 | 62 | 88 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.025 | 0.034 | 0.000 | 0.008 | 0.010 | 1.31 | - | 27 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.022 | 0.036 | 0.001 | 0.006 | 0.008 | 1.62 | - | 24 | 34 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 0.000 | 0.001 | 1.47 | - | 21 | 26 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.023 | 0.035 | 0.001 | 0.000 | 0.001 | 1.54 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.025 | 0.036 | 0.002 | 0.101 | 0.089 | 1.00 | 0.88 | 62 | 89 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.023 | 0.035 | 0.001 | 0.022 | 0.012 | 1.08 | - | 27 | 37 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.025 | 0.034 | 0.001 | 0.001 | 0.001 | 1.33 | - | 21 | 27 | same (92) |
| join_duplicate_a/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.002 | 12.189 | 6.224 | 0.51 | 0.51 | 471 | 728 | same (1000000) |
| join_duplicate_b1/d1000_relsize10000_cyc | 0.021 | 0.033 | 0.001 | 0.471 | 0.464 | 1.01 | 0.98 | 222 | 357 | same (639740) |
| join_duplicate_b2/d1000_relsize10000_cyc | 0.022 | 0.033 | 0.000 | 0.045 | 0.059 | 1.38 | 1.32 | 51 | 72 | same (95899) |
| join2 | - | - | 0.000 | 0.518 | 0.589 | 1.14 | 1.14 | 228 | 335 | same (12380495) |
| dblp | 2.614 | 2.954 | 0.535 | 0.734 | 0.323 | 0.97 | 0.44 | 409 | 850 | same (4035) |
| mondial | 0.191 | 0.077 | 0.004 | 0.001 | 0.008 | 0.44 | - | 48 | 38 | same (888) |
| join_a/d1000_relsize50000_cyc | 0.142 | 0.159 | 0.007 | 48.079 | 17.020 | 0.36 | 0.35 | 216 | 308 | same (1000000) |
| join_b1/d1000_relsize50000_cyc | 0.138 | 0.155 | 0.004 | 1.839 | 1.375 | 0.78 | 0.75 | 138 | 201 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.135 | 0.154 | 0.002 | 0.322 | 0.202 | 0.78 | 0.63 | 97 | 135 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.142 | 0.160 | 0.009 | 0.109 | 0.110 | 1.07 | 1.01 | 83 | 125 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.138 | 0.157 | 0.005 | 0.002 | 0.005 | 1.15 | - | 45 | 59 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.136 | 0.155 | 0.003 | 0.000 | 0.002 | 1.15 | - | 45 | 58 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.136 | 0.161 | 0.009 | 1.886 | 1.410 | 0.77 | 0.75 | 139 | 206 | same (1000) |
| join_fb_b1/d1000_relsize50000_cyc | 0.134 | 0.160 | 0.006 | 0.750 | 0.246 | 0.45 | 0.33 | 97 | 138 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.138 | 0.154 | 0.004 | 0.024 | 0.004 | 0.98 | - | 45 | 57 | same (944) |
| join_duplicate_a/d1000_relsize50000_cyc | 0.135 | 0.159 | 0.008 | 240.003 | 85.408 | 0.36 | 0.36 | 893 | 1305 | unchecked (xsb timeout) |
| join_duplicate_b1/d1000_relsize50000_cyc | 0.133 | 0.156 | 0.004 | 9.230 | 6.967 | 0.76 | 0.75 | 504 | 785 | same (1000000) |
| join_duplicate_b2/d1000_relsize50000_cyc | 0.135 | 0.152 | 0.002 | 1.646 | 1.200 | 0.76 | 0.73 | 299 | 461 | same (927692) |
| join_a/d1000_relsize250000_cyc | 2.220 | 0.793 | 0.047 | 73.653 | 31.476 | 0.43 | 0.43 | 344 | 471 | same (1000000) |
| join_b1/d1000_relsize250000_cyc | 2.221 | 0.767 | 0.024 | 19.369 | 12.813 | 0.63 | 0.66 | 263 | 350 | same (1000000) |
| join_b2/d1000_relsize250000_cyc | 2.231 | 0.765 | 0.013 | 9.324 | 5.511 | 0.54 | 0.59 | 223 | 278 | same (1000000) |
| join_bf_a/d1000_relsize250000_cyc | 2.236 | 0.804 | 0.058 | 2.150 | 1.895 | 0.61 | 0.88 | 208 | 299 | same (1000) |
| join_bf_b1/d1000_relsize250000_cyc | 2.249 | 0.776 | 0.035 | 0.019 | 0.035 | 0.36 | - | 168 | 222 | same (1000) |
| join_bf_b2/d1000_relsize250000_cyc | 2.189 | 0.769 | 0.024 | 0.002 | 0.019 | 0.36 | - | 168 | 214 | same (1000) |
| join_fb_a/d1000_relsize250000_cyc | 2.199 | 0.820 | 0.067 | 19.746 | 12.764 | 0.62 | 0.65 | 264 | 373 | same (1000) |
| join_fb_b1/d1000_relsize250000_cyc | 2.197 | 0.786 | 0.043 | 14.527 | 5.085 | 0.35 | 0.35 | 223 | 295 | same (1000) |
| join_fb_b2/d1000_relsize250000_cyc | 2.214 | 0.773 | 0.025 | 1.029 | 0.022 | 0.25 | 0.02 | 168 | 207 | same (1000) |
| join_duplicate_a/d1000_relsize250000_cyc | 2.220 | 0.808 | 0.048 | 365.242 | 155.746 | 0.43 | 0.43 | 1044 | 1478 | unchecked (xsb timeout) |
| join_duplicate_b1/d1000_relsize250000_cyc | 2.200 | 0.769 | 0.025 | 97.846 | 63.769 | 0.65 | 0.65 | 640 | 945 | same (1000000) |
| join_duplicate_b2/d1000_relsize250000_cyc | 2.221 | 0.763 | 0.013 | 46.374 | 26.573 | 0.56 | 0.57 | 439 | 617 | same (1000000) |

## stratified-negation

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| sg/sg_d500_parsize5000_sibsize1000 | 0.003 | 0.007 | 0.001 | 2.293 | 1.608 | 0.70 | 0.70 | 99 | 169 | same (0) |
| win/win_upper50000 | 0.049 | 0.069 | 0.004 | 0.046 | 0.071 | 1.48 | 1.55 | 42 | 85 | same (33336) |
| sg/sg_d1000_parsize5000_sibsize1000 | 0.003 | 0.007 | 0.001 | 3.925 | 3.444 | 0.88 | 0.88 | 344 | 599 | same (0) |
| win/win_upper100000 | 0.098 | 0.139 | 0.011 | 0.115 | 0.173 | 1.46 | 1.51 | 69 | 152 | same (66670) |
| sg/sg_d500_parsize10000_sibsize2000 | 0.006 | 0.011 | 0.001 | 7.358 | 5.253 | 0.71 | 0.71 | 100 | 170 | same (0) |
| win/win_upper250000 | 0.252 | 0.349 | 0.031 | 0.395 | 0.497 | 1.31 | 1.26 | 151 | 347 | same (166669) |
| sg/sg_d1000_parsize10000_sibsize2000 | 0.006 | 0.011 | 0.001 | 10.575 | 8.047 | 0.76 | 0.76 | 346 | 607 | same (0) |
| win/win_upper500000 | 0.486 | 0.704 | 0.075 | 0.892 | 1.142 | 1.34 | 1.28 | 287 | 676 | same (333336) |
| sg/sg_d500_parsize20000_sibsize4000 | 0.013 | 0.020 | 0.003 | 25.922 | 18.700 | 0.72 | 0.72 | 104 | 173 | same (0) |
| win/win_upper1000000 | 0.990 | 1.451 | 0.180 | 1.951 | 2.421 | 1.32 | 1.24 | 560 | 1334 | same (666669) |

## nonstratified-negation

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| win/win_upper50000 | 0.023 | 0.037 | 0.003 | 0.048 | 0.118 | 2.11 | 2.46 | 83 | 132 | same (50000) |
| magicset/ms_d1000_relsize10000 | 0.014 | 0.018 | 0.001 | 0.302 | 0.936 | 3.02 | 3.10 | 406 | 311 | same (0) |
| win/win_upper100000 | 0.050 | 0.070 | 0.006 | 0.090 | 0.262 | 2.37 | 2.91 | 156 | 245 | same (100000) |
| magicset/ms_d1000_relsize50000 | 0.051 | 0.069 | 0.005 | 0.317 | 0.978 | 2.87 | 3.08 | 409 | 333 | same (0) |
| win/win_upper250000 | 0.122 | 0.179 | 0.019 | 0.232 | 0.664 | 2.38 | 2.86 | 376 | 577 | same (250000) |
| magicset/ms_d5000_relsize100000 | 0.125 | 0.146 | 0.012 | 8.028 | 24.970 | 3.08 | 3.11 | 12313 | 7028 | same (0) |
| win/win_upper500000 | 0.248 | 0.366 | 0.047 | 0.482 | 1.446 | 2.48 | 3.00 | 746 | 1135 | same (500000) |
| magicset/ms_d1000_relsize250000 | 0.256 | 0.336 | 0.034 | 0.400 | 1.213 | 2.35 | 3.03 | 428 | 432 | same (0) |
| win/win_upper1000000 | 0.484 | 0.753 | 0.120 | 1.001 | 3.044 | 2.54 | 3.04 | 1486 | 2253 | same (1000000) |
| magicset/ms_d5000_relsize500000 | 0.540 | 0.700 | 0.085 | 8.277 | 26.663 | 3.11 | 3.22 | 12347 | 7218 | same (0) |

## compound-terms

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| queens/queens8 | - | - | 0.000 | 0.001 | 0.001 | - | - | 19 | 20 | same (92) |
| puzzle16/steps14 | - | - | 0.000 | 0.976 | 0.355 | 0.36 | 0.36 | 35 | 29 | - |
| bitrev/length16 | - | - | 0.000 | 1.540 | 0.475 | 0.31 | 0.31 | 84 | 139 | same (65536) |
| queens/queens10 | - | - | 0.000 | 0.026 | 0.035 | 1.35 | 1.35 | 19 | 20 | same (724) |
| puzzle16/steps16 | - | - | 0.000 | 1.720 | 0.603 | 0.35 | 0.35 | 50 | 34 | - |
| bitrev/length17 | - | - | 0.000 | 3.893 | 1.049 | 0.27 | 0.27 | 154 | 259 | same (131072) |
| queens/queens12 | - | - | 0.000 | 0.801 | 1.078 | 1.35 | 1.35 | 19 | 20 | same (14200) |
| puzzle16/steps18 | - | - | 0.000 | 3.515 | 1.166 | 0.33 | 0.33 | 82 | 48 | - |
| bitrev/length18 | - | - | 0.000 | 10.857 | 2.336 | 0.22 | 0.22 | 314 | 499 | same (262144) |
| queens/queens14 | - | - | 0.000 | 30.528 | 42.483 | 1.39 | 1.39 | 19 | 20 | same (365596) |
| puzzle16/steps20 | - | - | 0.000 | 5.999 | 2.015 | 0.34 | 0.34 | 124 | 71 | - |
| bitrev/length19 | - | - | 0.000 | 29.921 | 5.017 | 0.17 | 0.17 | 614 | 980 | same (524288) |
| puzzle16/steps22 | - | - | 0.000 | 13.754 | 4.413 | 0.32 | 0.32 | 248 | 128 | - |
| bitrev/length20 | - | - | 0.000 | 67.029 | 10.709 | 0.16 | 0.16 | 1181 | 1942 | same (1048576) |

## indexing

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| test/upper50000_pattern(1,i) | 0.245 | 0.010 | 0.000 | 219.053 | 0.020 | 0.00 | 0.00 | 25 | 30 | - |
| test/upper50000_pattern(i,1) | 0.244 | 0.010 | 0.000 | 0.065 | 0.020 | 0.10 | - | 25 | 30 | - |
| test/upper50000_pattern(i,i) | 0.244 | 0.011 | 0.000 | 0.071 | 0.022 | 0.10 | 0.30 | 25 | 32 | - |
| test/upper100000_pattern(1,i) | 0.523 | 0.021 | 0.000 | timeout | 0.042 | - | - | 29 | 42 | - |
| test/upper100000_pattern(i,1) | 0.489 | 0.021 | 0.000 | 0.150 | 0.041 | 0.10 | 0.27 | 31 | 42 | - |
| test/upper100000_pattern(i,i) | 0.496 | 0.022 | 0.000 | 0.145 | 0.046 | 0.11 | 0.32 | 31 | 46 | - |
| test/upper250000_pattern(1,i) | 1.388 | 0.053 | 0.000 | timeout | 0.147 | - | - | 47 | 74 | - |
| test/upper250000_pattern(i,1) | 1.213 | 0.054 | 0.000 | 0.436 | 0.137 | 0.12 | 0.31 | 52 | 74 | - |
| test/upper250000_pattern(i,i) | 1.227 | 0.060 | 0.000 | 0.406 | 0.150 | 0.13 | 0.37 | 52 | 82 | - |
| test/upper500000_pattern(1,i) | 2.787 | 0.106 | 0.000 | timeout | 0.347 | - | - | 63 | 130 | - |
| test/upper500000_pattern(i,1) | 2.445 | 0.106 | 0.000 | 1.105 | 0.316 | 0.12 | 0.29 | 93 | 130 | - |
| test/upper500000_pattern(i,i) | 2.430 | 0.117 | 0.000 | 1.079 | 0.347 | 0.13 | 0.32 | 94 | 146 | - |
| test/upper1000000_pattern(1,i) | 5.322 | 0.212 | 0.000 | timeout | 0.731 | - | - | 63 | 241 | - |
| test/upper1000000_pattern(i,1) | 4.896 | 0.216 | 0.000 | 3.072 | 0.707 | 0.12 | 0.23 | 164 | 241 | - |
| test/upper1000000_pattern(i,i) | 4.818 | 0.236 | 0.000 | 3.073 | 0.791 | 0.13 | 0.26 | 164 | 273 | - |

## wordnet

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| SameSynset | 0.168 | 0.239 | 0.014 | 0.072 | 0.054 | 1.22 | 0.75 | 61 | 89 | same (558996) |
| AllGlosses | 0.343 | 0.353 | 0.007 | 0.048 | 0.040 | 1.00 | 0.83 | 89 | 114 | same (223716) |
| AllDirectHypernyms | 0.224 | 0.307 | 0.020 | 0.082 | 0.058 | 1.19 | 0.71 | 78 | 108 | same (329402) |
| AllHypernyms | 0.226 | 0.306 | 0.020 | 0.367 | 0.306 | 1.03 | 0.83 | 154 | 200 | same (2323413) |
| AllDirectHyponyms | 0.220 | 0.306 | 0.020 | 0.124 | 0.077 | 1.11 | 0.62 | 78 | 104 | same (329402) |
| AllHyponyms | 0.226 | 0.307 | 0.019 | 0.616 | 0.381 | 0.81 | 0.62 | 135 | 189 | same (2323413) |
| AllDirectMeronyms | 0.175 | 0.250 | 0.015 | 0.040 | 0.033 | 1.31 | 0.82 | 64 | 91 | same (60486) |
| AllMeronyms | 0.172 | 0.249 | 0.015 | 0.120 | 0.117 | 1.25 | 0.97 | 88 | 116 | same (487501) |
| AllDirectHolonyms | 0.181 | 0.250 | 0.015 | 0.030 | 0.030 | 1.32 | 0.99 | 64 | 92 | same (60486) |
| AllHolonyms | 0.175 | 0.249 | 0.015 | 0.086 | 0.109 | 1.39 | 1.26 | 93 | 122 | same (487501) |
| AllDirectTroponyms | 0.169 | 0.243 | 0.014 | 0.014 | 0.023 | 1.46 | - | 61 | 89 | same (2352) |
| AllTroponyms | 0.178 | 0.241 | 0.015 | 0.028 | 0.076 | 1.55 | 2.70 | 86 | 114 | same (2653) |
| AllDirectAdjectiveClusters | 0.186 | 0.254 | 0.015 | 0.040 | 0.033 | 1.28 | 0.83 | 65 | 93 | same (50746) |
| AllAdjectiveClusters | 0.184 | 0.257 | 0.015 | 0.135 | 0.142 | 1.24 | 1.05 | 100 | 129 | same (688452) |
| AllAntonyms | 0.165 | 0.259 | 0.027 | 0.027 | 0.024 | 1.46 | 0.89 | 63 | 89 | same (12949) |

## lubm

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| query1 | 1.610 | 1.114 | 0.000 | 0.000 | 0.022 | 0.71 | - | 196 | 248 | same (4) |
| query2 | 1.594 | 1.107 | 0.000 | 0.032 | 0.071 | 0.72 | 2.23 | 216 | 286 | same (28) |
| query9 | 1.598 | 1.117 | 0.000 | 0.039 | 0.091 | 0.74 | 2.32 | 200 | 281 | same (2540) |
