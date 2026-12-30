# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-133-gabefe109b, PGO build
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Tabling: declared
- Runs: 3 per engine, 1 case(s) at a time, one core each, after screening 6 in parallel
- Limits: 600 s, 16 GB
- Load at start: 0.3
- Data seed: 1

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. XSB creates indexes while loading. SWI-Prolog normally does so when a query first needs them. Here, it creates the indexes the query needs at the end of loading: "index SWI" is the part of "load SWI" this takes. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 61 | 61 | 0.48 | 0.79 | 0 | 0 | 0 |
| large-joins | 39 | 29 | 0.82 | 0.58 | 10 | 9 | 0 |
| stratified-negation | 10 | 10 | 1.39 | 1.50 | 0 | 0 | 0 |
| nonstratified-negation | 10 | 10 | 4.05 | 4.94 | 0 | 0 | 0 |
| compound-terms | 14 | 13 | 0.40 | 0.40 | 0 | 0 | 0 |
| indexing | 15 | 11 | 0.06 | 0.13 | 4 | 0 | 0 |
| wordnet | 15 | 15 | 1.30 | 1.06 | 0 | 0 | 0 |
| lubm | 3 | 3 | 0.72 | 2.69 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 152 compared cases: **0.62**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc/tc_d1000_parsize50000_cyc | 0.035 | 0.032 | 0.000 | 3.465 | 2.456 | 0.71 | 0.71 | 140 | 142 | same (1000000) |
| tc_bf/tc_d1000_parsize50000_cyc | 0.034 | 0.034 | 0.002 | 1.597 | 1.135 | 0.72 | 0.71 | 86 | 127 | same (1000) |
| tc_fb/tc_d1000_parsize50000_cyc | 0.034 | 0.038 | 0.005 | 0.004 | 0.006 | 1.14 | - | 23 | 33 | same (1000) |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 1.136 | 0.832 | 0.74 | 0.73 | 44 | 48 | same (250000) |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 0.939 | 0.771 | 0.83 | 0.82 | 30 | 43 | same (500) |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.001 | 1.259 | 0.881 | 0.70 | 0.70 | 31 | 50 | same (500) |
| tc/tc_d1000_parsize50000_nocyc | 0.053 | 0.032 | 0.000 | 0.925 | 0.852 | 0.90 | 0.92 | 82 | 90 | same (469825) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.055 | 0.034 | 0.001 | 0.323 | 0.262 | 0.78 | 0.81 | 41 | 48 | same (972) |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.056 | 0.038 | 0.006 | 0.004 | 0.006 | 0.74 | - | 23 | 33 | same (0) |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.731 | 0.537 | 0.74 | 0.73 | 38 | 41 | same (198760) |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.403 | 0.274 | 0.69 | 0.68 | 23 | 28 | same (455) |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.001 | 0.843 | 0.423 | 0.51 | 0.50 | 24 | 30 | same (448) |
| wine | 0.001 | 0.004 | 0.000 | 1.168 | 2.753 | 2.36 | 2.36 | 320 | 463 | same (89) |
| tc/tc_d1000_parsize250000_cyc | 0.802 | 0.152 | 0.000 | 19.279 | 9.409 | 0.48 | 0.49 | 221 | 235 | same (1000000) |
| tc_bf/tc_d1000_parsize250000_cyc | 0.814 | 0.163 | 0.011 | 8.181 | 4.437 | 0.51 | 0.54 | 167 | 212 | same (1000) |
| tc_fb/tc_d1000_parsize250000_cyc | 0.798 | 0.191 | 0.039 | 0.023 | 0.026 | 0.26 | 1.14 | 53 | 85 | same (1000) |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.000 | 1.787 | 1.805 | 1.01 | 1.01 | 126 | 116 | same (1000000) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 0.002 | 0.007 | 0.000 | 1.359 | 1.325 | 0.98 | 0.97 | 72 | 103 | same (1000) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 0.003 | 0.007 | 0.001 | 1.911 | 1.555 | 0.82 | 0.81 | 72 | 111 | same (1000) |
| tc/tc_d1000_parsize250000_nocyc | 1.513 | 0.151 | 0.000 | 5.397 | 4.894 | 0.73 | 0.91 | 167 | 190 | same (497620) |
| tc_bf/tc_d1000_parsize250000_nocyc | 1.493 | 0.163 | 0.012 | 2.041 | 1.437 | 0.45 | 0.70 | 73 | 82 | same (993) |
| tc_fb/tc_d1000_parsize250000_nocyc | 1.494 | 0.195 | 0.041 | 0.036 | 0.073 | 0.18 | 2.03 | 53 | 85 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.564 | 0.554 | 0.99 | 0.98 | 74 | 78 | same (532318) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.000 | 0.038 | 0.028 | 0.85 | 0.74 | 20 | 26 | same (781) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.003 | 0.007 | 0.001 | 0.561 | 0.283 | 0.51 | 0.50 | 35 | 46 | same (751) |
| tc/tc_d1000_parsize500000_cyc | 8.019 | 0.300 | 0.000 | 43.609 | 27.929 | 0.55 | 0.64 | 326 | 348 | same (1000000) |
| tc_bf/tc_d1000_parsize500000_cyc | 7.949 | 0.321 | 0.023 | 16.421 | 8.463 | 0.36 | 0.52 | 264 | 308 | same (1000) |
| tc_fb/tc_d1000_parsize500000_cyc | 7.814 | 0.396 | 0.093 | 0.051 | 0.053 | 0.06 | 1.04 | 91 | 150 | same (1000) |
| sg/sg_d500_parsize10000_sibsize2000_cyc | 0.006 | 0.010 | 0.000 | 4.012 | 2.844 | 0.71 | 0.71 | 46 | 50 | same (250000) |
| sg_bf/sg_d500_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 3.226 | 2.375 | 0.74 | 0.74 | 32 | 46 | same (500) |
| sg_fb/sg_d500_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 4.109 | 2.579 | 0.63 | 0.63 | 32 | 53 | same (500) |
| tc/tc_d1000_parsize500000_nocyc | 16.372 | 0.300 | 0.000 | 11.882 | 14.541 | 0.52 | 1.22 | 272 | 308 | same (499600) |
| tc_bf/tc_d1000_parsize500000_nocyc | 16.798 | 0.325 | 0.024 | 4.370 | 2.957 | 0.16 | 0.68 | 112 | 125 | same (1000) |
| tc_fb/tc_d1000_parsize500000_nocyc | 16.694 | 0.396 | 0.096 | 0.125 | 0.181 | 0.03 | 1.45 | 91 | 150 | same (1) |
| sg/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.010 | 0.000 | 3.668 | 2.819 | 0.77 | 0.77 | 44 | 46 | same (232327) |
| sg_bf/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 2.347 | 1.845 | 0.79 | 0.79 | 25 | 30 | same (487) |
| sg_fb/sg_d500_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 4.279 | 2.475 | 0.58 | 0.58 | 26 | 32 | same (484) |
| tc/tc_d2000_parsize500000_cyc | 4.032 | 0.308 | 0.000 | 89.972 | 43.502 | 0.47 | 0.48 | 654 | 625 | same (4000000) |
| tc_bf/tc_d2000_parsize500000_cyc | 3.888 | 0.329 | 0.023 | 43.111 | 19.819 | 0.43 | 0.46 | 432 | 539 | same (2000) |
| tc_fb/tc_d2000_parsize500000_cyc | 4.153 | 0.402 | 0.094 | 0.049 | 0.061 | 0.11 | 1.24 | 92 | 151 | same (2000) |
| sg/sg_d1000_parsize10000_sibsize2000_cyc | 0.007 | 0.010 | 0.000 | 5.384 | 4.745 | 0.88 | 0.88 | 128 | 118 | same (1000000) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_cyc | 0.007 | 0.011 | 0.001 | 4.171 | 3.431 | 0.82 | 0.82 | 74 | 105 | same (1000) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_cyc | 0.006 | 0.011 | 0.001 | 5.654 | 3.871 | 0.69 | 0.68 | 74 | 114 | same (1000) |
| tc/tc_d2000_parsize500000_nocyc | 8.278 | 0.307 | 0.000 | 53.237 | 44.175 | 0.72 | 0.83 | 435 | 456 | same (1983920) |
| tc_bf/tc_d2000_parsize500000_nocyc | 8.427 | 0.329 | 0.024 | 9.077 | 5.892 | 0.36 | 0.65 | 172 | 186 | same (1995) |
| tc_fb/tc_d2000_parsize500000_nocyc | 8.388 | 0.400 | 0.094 | 0.099 | 0.186 | 0.07 | 1.88 | 91 | 151 | same (0) |
| sg/sg_d1000_parsize10000_sibsize2000_nocyc | 0.007 | 0.010 | 0.000 | 3.412 | 3.498 | 1.03 | 1.03 | 102 | 98 | same (768570) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_nocyc | 0.006 | 0.011 | 0.001 | 1.343 | 1.016 | 0.76 | 0.76 | 40 | 48 | same (912) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_nocyc | 0.007 | 0.011 | 0.001 | 3.405 | 1.918 | 0.57 | 0.56 | 47 | 57 | same (895) |
| tc/tc_d2000_parsize1000000_cyc | 34.777 | 0.619 | 0.000 | 203.782 | 100.407 | 0.42 | 0.49 | 873 | 856 | same (4000000) |
| tc_bf/tc_d2000_parsize1000000_cyc | 34.762 | 0.663 | 0.047 | 88.941 | 35.719 | 0.29 | 0.40 | 633 | 731 | same (2000) |
| tc_fb/tc_d2000_parsize1000000_cyc | 34.397 | 0.842 | 0.225 | 0.105 | 0.114 | 0.03 | 1.09 | 168 | 282 | same (2000) |
| sg/sg_d500_parsize20000_sibsize4000_cyc | 0.015 | 0.018 | 0.001 | 14.607 | 10.093 | 0.69 | 0.69 | 50 | 55 | same (250000) |
| sg_bf/sg_d500_parsize20000_sibsize4000_cyc | 0.016 | 0.019 | 0.001 | 11.692 | 8.183 | 0.70 | 0.70 | 36 | 52 | same (500) |
| sg_fb/sg_d500_parsize20000_sibsize4000_cyc | 0.015 | 0.020 | 0.002 | 14.717 | 8.643 | 0.59 | 0.59 | 36 | 60 | same (500) |
| tc/tc_d2000_parsize1000000_nocyc | 64.577 | 0.621 | 0.000 | 115.987 | 101.557 | 0.57 | 0.88 | 655 | 697 | same (1994948) |
| tc_bf/tc_d2000_parsize1000000_nocyc | 64.799 | 0.656 | 0.049 | 21.291 | 11.795 | 0.14 | 0.55 | 250 | 271 | same (1999) |
| tc_fb/tc_d2000_parsize1000000_nocyc | 64.301 | 0.845 | 0.231 | 0.231 | 0.416 | 0.02 | 1.80 | 168 | 282 | same (0) |
| sg/sg_d500_parsize20000_sibsize4000_nocyc | 0.020 | 0.018 | 0.001 | 14.502 | 12.333 | 0.85 | 0.85 | 49 | 52 | same (240424) |
| sg_bf/sg_d500_parsize20000_sibsize4000_nocyc | 0.020 | 0.019 | 0.002 | 11.474 | 10.513 | 0.92 | 0.92 | 28 | 33 | same (493) |
| sg_fb/sg_d500_parsize20000_sibsize4000_nocyc | 0.018 | 0.020 | 0.003 | 17.102 | 11.245 | 0.66 | 0.66 | 28 | 35 | same (490) |

## large-joins

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 5.180 | 3.960 | 0.77 | 0.76 | 84 | 98 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 0.126 | 0.112 | 0.97 | 0.89 | 62 | 92 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.022 | 0.033 | 0.000 | 0.009 | 0.010 | 1.40 | - | 28 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.023 | 0.034 | 0.001 | 0.004 | 0.004 | 1.43 | - | 21 | 27 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 0.000 | 0.001 | 1.44 | - | 21 | 26 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 0.000 | 0.001 | 1.43 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.025 | 0.035 | 0.002 | 1.718 | 0.505 | 0.31 | 0.29 | 21 | 27 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.024 | 0.034 | 0.001 | 0.017 | 0.005 | 0.97 | - | 21 | 27 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.025 | 0.035 | 0.001 | 0.001 | 0.001 | 1.37 | - | 21 | 27 | same (92) |
| join_duplicate_a/d1000_relsize10000_cyc | 0.025 | 0.034 | 0.001 | 16.186 | 11.317 | 0.70 | 0.70 | 21 | 26 | unchecked (xsb timeout) |
| join_duplicate_b1/d1000_relsize10000_cyc | 0.022 | 0.033 | 0.001 | 0.168 | 0.106 | 0.73 | 0.63 | 21 | 26 | same (4999710) |
| join_duplicate_b2/d1000_relsize10000_cyc | 0.022 | 0.032 | 0.000 | 0.015 | 0.011 | 1.14 | - | 21 | 25 | same (499985) |
| join2 | - | - | 0.000 | 0.480 | 0.603 | 1.26 | 1.26 | 228 | 336 | same (12380495) |
| dblp | 2.643 | 2.951 | 0.515 | 0.737 | 0.367 | 0.98 | 0.50 | 409 | 775 | same (4035) |
| mondial | 0.186 | 0.078 | 0.003 | 0.001 | 0.008 | 0.46 | - | 48 | 37 | same (888) |
| join_a/d1000_relsize50000_cyc | 0.165 | 0.169 | - | timeout | timeout | - | - | 108 | 130 | - |
| join_b1/d1000_relsize50000_cyc | 0.141 | 0.154 | 0.003 | 6.762 | 5.047 | 0.75 | 0.75 | 109 | 127 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.140 | 0.152 | 0.001 | 0.375 | 0.224 | 0.73 | 0.60 | 104 | 136 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.134 | 0.161 | 0.009 | 9.913 | 8.639 | 0.88 | 0.87 | 45 | 61 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.132 | 0.156 | 0.005 | 0.005 | 0.007 | 1.20 | - | 45 | 58 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.133 | 0.153 | 0.003 | 0.000 | 0.003 | 1.17 | - | 45 | 56 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.145 | 0.170 | - | timeout | timeout | - | - | 45 | 61 | - |
| join_fb_b1/d1000_relsize50000_cyc | 0.137 | 0.156 | 0.006 | 1.172 | 0.124 | 0.21 | 0.11 | 45 | 58 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.134 | 0.156 | 0.004 | 0.024 | 0.004 | 1.01 | - | 45 | 57 | same (944) |
| join_duplicate_a/d1000_relsize50000_cyc | 0.147 | 0.168 | - | timeout | timeout | - | - | 45 | 58 | - |
| join_duplicate_b1/d1000_relsize50000_cyc | 0.136 | 0.155 | 0.004 | 14.991 | 9.824 | 0.66 | 0.66 | 45 | 56 | unchecked (xsb timeout) |
| join_duplicate_b2/d1000_relsize50000_cyc | 0.138 | 0.151 | 0.001 | 0.311 | 0.205 | 0.80 | 0.66 | 45 | 54 | same (12500205) |
| join_a/d1000_relsize250000_cyc | 9.386 | 0.786 | - | timeout | timeout | - | - | 167 | 222 | - |
| join_b1/d1000_relsize250000_cyc | 9.571 | 0.778 | - | timeout | timeout | - | - | 230 | 278 | - |
| join_b2/d1000_relsize250000_cyc | 2.191 | 0.750 | 0.011 | 10.271 | 9.337 | 0.81 | 0.91 | 231 | 278 | same (1000000) |
| join_bf_a/d1000_relsize250000_cyc | 9.795 | 0.821 | - | timeout | timeout | - | - | 167 | 229 | - |
| join_bf_b1/d1000_relsize250000_cyc | 2.242 | 0.783 | 0.033 | 0.585 | 1.526 | 0.81 | 2.61 | 168 | 214 | same (1000) |
| join_bf_b2/d1000_relsize250000_cyc | 2.305 | 0.766 | 0.022 | 0.002 | 0.024 | 0.34 | - | 168 | 207 | same (1000) |
| join_fb_a/d1000_relsize250000_cyc | 9.386 | 0.814 | - | timeout | timeout | - | - | 167 | 230 | - |
| join_fb_b1/d1000_relsize250000_cyc | 8.765 | 0.779 | 0.038 | timeout | 8.460 | - | - | 168 | 215 | - |
| join_fb_b2/d1000_relsize250000_cyc | 2.199 | 0.763 | 0.026 | 1.221 | 0.023 | 0.23 | 0.02 | 168 | 207 | same (1000) |
| join_duplicate_a/d1000_relsize250000_cyc | 9.420 | 0.776 | - | timeout | timeout | - | - | 168 | 222 | - |
| join_duplicate_b1/d1000_relsize250000_cyc | 9.271 | 0.811 | - | timeout | timeout | - | - | 167 | 206 | - |
| join_duplicate_b2/d1000_relsize250000_cyc | 2.165 | 0.749 | 0.012 | 9.214 | 20.268 | 1.85 | 2.20 | 167 | 199 | unchecked (xsb timeout) |

## stratified-negation

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| sg/sg_d500_parsize5000_sibsize1000 | 0.003 | 0.007 | 0.001 | 1.350 | 1.357 | 1.01 | 1.00 | 107 | 158 | same (0) |
| win/win_upper50000 | 0.049 | 0.069 | 0.004 | 0.047 | 0.132 | 2.10 | 2.81 | 42 | 93 | same (33336) |
| sg/sg_d1000_parsize5000_sibsize1000 | 0.003 | 0.007 | 0.001 | 2.489 | 4.099 | 1.65 | 1.65 | 380 | 563 | same (0) |
| win/win_upper100000 | 0.097 | 0.139 | 0.011 | 0.120 | 0.297 | 2.01 | 2.48 | 69 | 168 | same (66670) |
| sg/sg_d500_parsize10000_sibsize2000 | 0.006 | 0.011 | 0.001 | 4.176 | 3.461 | 0.83 | 0.83 | 109 | 158 | same (0) |
| win/win_upper250000 | 0.241 | 0.351 | 0.031 | 0.392 | 0.784 | 1.79 | 2.00 | 151 | 388 | same (166669) |
| sg/sg_d1000_parsize10000_sibsize2000 | 0.006 | 0.011 | 0.001 | 6.257 | 7.649 | 1.22 | 1.22 | 382 | 571 | same (0) |
| win/win_upper500000 | 0.492 | 0.715 | 0.073 | 0.900 | 1.717 | 1.75 | 1.91 | 287 | 757 | same (333336) |
| sg/sg_d500_parsize20000_sibsize4000 | 0.016 | 0.019 | 0.002 | 14.646 | 10.617 | 0.73 | 0.72 | 113 | 158 | same (0) |
| win/win_upper1000000 | 0.972 | 1.457 | 0.180 | 1.956 | 3.604 | 1.72 | 1.84 | 560 | 1497 | same (666669) |

## nonstratified-negation

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| win/win_upper50000 | 0.026 | 0.037 | 0.003 | 0.048 | 0.262 | 4.08 | 5.45 | 83 | 293 | same (50000) |
| magicset/ms_d1000_relsize10000 | 0.015 | 0.018 | 0.001 | 0.295 | 1.138 | 3.73 | 3.86 | 406 | 312 | same (0) |
| win/win_upper100000 | 0.050 | 0.071 | 0.006 | 0.092 | 0.566 | 4.55 | 6.15 | 156 | 561 | same (100000) |
| magicset/ms_d1000_relsize50000 | 0.053 | 0.068 | 0.005 | 0.314 | 1.180 | 3.43 | 3.76 | 409 | 335 | same (0) |
| win/win_upper250000 | 0.122 | 0.178 | 0.019 | 0.231 | 1.604 | 5.05 | 6.95 | 376 | 1470 | same (250000) |
| magicset/ms_d5000_relsize100000 | 0.122 | 0.145 | 0.010 | 8.098 | 30.278 | 3.70 | 3.74 | 12313 | 7044 | same (0) |
| win/win_upper500000 | 0.245 | 0.367 | 0.048 | 0.479 | 3.316 | 5.08 | 6.92 | 746 | 2903 | same (500000) |
| magicset/ms_d1000_relsize250000 | 0.259 | 0.328 | 0.034 | 0.405 | 1.473 | 2.71 | 3.64 | 428 | 434 | same (0) |
| win/win_upper1000000 | 0.482 | 0.753 | 0.119 | 0.982 | 6.921 | 5.22 | 7.05 | 1486 | 5828 | same (1000000) |
| magicset/ms_d5000_relsize500000 | 0.532 | 0.678 | 0.076 | 8.322 | 31.895 | 3.68 | 3.83 | 12347 | 7234 | same (0) |

## compound-terms

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| queens/queens8 | - | - | 0.000 | 0.001 | 0.001 | - | - | 19 | 19 | same (92) |
| puzzle16/steps14 | - | - | 0.000 | 0.985 | 0.361 | 0.37 | 0.37 | 35 | 29 | - |
| bitrev/length16 | - | - | 0.000 | 1.562 | 0.516 | 0.33 | 0.33 | 84 | 156 | same (65536) |
| queens/queens10 | - | - | 0.000 | 0.026 | 0.035 | 1.33 | 1.33 | 19 | 19 | same (724) |
| puzzle16/steps16 | - | - | 0.000 | 1.727 | 0.606 | 0.35 | 0.35 | 50 | 34 | - |
| bitrev/length17 | - | - | 0.000 | 3.884 | 1.146 | 0.30 | 0.30 | 154 | 294 | same (131072) |
| queens/queens12 | - | - | 0.000 | 0.808 | 1.084 | 1.34 | 1.34 | 19 | 19 | same (14200) |
| puzzle16/steps18 | - | - | 0.000 | 3.574 | 1.191 | 0.33 | 0.33 | 82 | 48 | - |
| bitrev/length18 | - | - | 0.000 | 10.874 | 2.539 | 0.23 | 0.23 | 314 | 570 | same (262144) |
| queens/queens14 | - | - | 0.000 | 30.661 | 42.188 | 1.38 | 1.38 | 19 | 19 | same (365596) |
| puzzle16/steps20 | - | - | 0.000 | 6.079 | 2.015 | 0.33 | 0.33 | 124 | 71 | - |
| bitrev/length19 | - | - | 0.000 | 30.062 | 5.381 | 0.18 | 0.18 | 614 | 1119 | same (524288) |
| puzzle16/steps22 | - | - | 0.000 | 13.669 | 4.401 | 0.32 | 0.32 | 248 | 128 | - |
| bitrev/length20 | - | - | 0.000 | 67.234 | 11.346 | 0.17 | 0.17 | 1181 | 2218 | same (1048576) |

## indexing

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| test/upper50000_pattern(1,i) | 0.244 | 0.011 | 0.000 | 219.698 | 0.020 | 0.00 | 0.00 | 25 | 30 | - |
| test/upper50000_pattern(i,1) | 0.250 | 0.010 | 0.000 | 0.068 | 0.019 | 0.09 | - | 25 | 30 | - |
| test/upper50000_pattern(i,i) | 0.243 | 0.012 | 0.000 | 0.068 | 0.021 | 0.10 | 0.31 | 24 | 32 | - |
| test/upper100000_pattern(1,i) | 0.561 | 0.021 | 0.000 | timeout | 0.041 | - | - | 29 | 42 | - |
| test/upper100000_pattern(i,1) | 0.496 | 0.021 | 0.000 | 0.153 | 0.040 | 0.10 | 0.26 | 31 | 42 | - |
| test/upper100000_pattern(i,i) | 0.492 | 0.023 | 0.000 | 0.154 | 0.044 | 0.11 | 0.28 | 31 | 46 | - |
| test/upper250000_pattern(1,i) | 1.349 | 0.054 | 0.000 | timeout | 0.143 | - | - | 47 | 74 | - |
| test/upper250000_pattern(i,1) | 1.268 | 0.055 | 0.000 | 0.438 | 0.135 | 0.11 | 0.31 | 52 | 74 | - |
| test/upper250000_pattern(i,i) | 1.247 | 0.059 | 0.000 | 0.429 | 0.146 | 0.12 | 0.34 | 52 | 82 | - |
| test/upper500000_pattern(1,i) | 2.782 | 0.107 | 0.000 | timeout | 0.335 | - | - | 63 | 130 | - |
| test/upper500000_pattern(i,1) | 2.460 | 0.108 | 0.000 | 1.104 | 0.312 | 0.12 | 0.28 | 93 | 130 | - |
| test/upper500000_pattern(i,i) | 2.444 | 0.119 | 0.000 | 1.090 | 0.338 | 0.13 | 0.31 | 94 | 146 | - |
| test/upper1000000_pattern(1,i) | 5.596 | 0.219 | 0.000 | timeout | 0.747 | - | - | 64 | 241 | - |
| test/upper1000000_pattern(i,1) | 4.836 | 0.218 | 0.000 | 3.192 | 0.702 | 0.11 | 0.22 | 164 | 241 | - |
| test/upper1000000_pattern(i,i) | 4.901 | 0.235 | 0.000 | 3.128 | 0.778 | 0.13 | 0.25 | 164 | 273 | - |

## wordnet

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| SameSynset | 0.166 | 0.240 | 0.015 | 0.072 | 0.056 | 1.24 | 0.77 | 61 | 89 | same (558996) |
| AllGlosses | 0.339 | 0.355 | 0.008 | 0.047 | 0.040 | 1.02 | 0.85 | 89 | 114 | same (223716) |
| AllDirectHypernyms | 0.221 | 0.307 | 0.020 | 0.081 | 0.063 | 1.22 | 0.78 | 78 | 108 | same (329402) |
| AllHypernyms | 0.220 | 0.309 | 0.019 | 0.369 | 0.348 | 1.11 | 0.94 | 154 | 200 | same (2323413) |
| AllDirectHyponyms | 0.216 | 0.306 | 0.019 | 0.123 | 0.085 | 1.15 | 0.69 | 78 | 105 | same (329402) |
| AllHyponyms | 0.216 | 0.309 | 0.019 | 0.611 | 0.446 | 0.92 | 0.73 | 135 | 194 | same (2323413) |
| AllDirectMeronyms | 0.184 | 0.250 | 0.015 | 0.039 | 0.035 | 1.28 | 0.91 | 64 | 91 | same (60486) |
| AllMeronyms | 0.169 | 0.249 | 0.015 | 0.119 | 0.154 | 1.39 | 1.29 | 88 | 117 | same (487501) |
| AllDirectHolonyms | 0.174 | 0.249 | 0.015 | 0.030 | 0.031 | 1.38 | 1.05 | 64 | 92 | same (60486) |
| AllHolonyms | 0.178 | 0.252 | 0.015 | 0.083 | 0.143 | 1.50 | 1.73 | 93 | 122 | same (487501) |
| AllDirectTroponyms | 0.169 | 0.248 | 0.015 | 0.013 | 0.025 | 1.50 | - | 61 | 89 | same (2352) |
| AllTroponyms | 0.166 | 0.240 | 0.015 | 0.028 | 0.108 | 1.79 | 3.86 | 86 | 114 | same (2653) |
| AllDirectAdjectiveClusters | 0.177 | 0.256 | 0.016 | 0.040 | 0.035 | 1.34 | 0.89 | 65 | 93 | same (50746) |
| AllAdjectiveClusters | 0.176 | 0.257 | 0.016 | 0.137 | 0.198 | 1.44 | 1.44 | 100 | 129 | same (688452) |
| AllAntonyms | 0.169 | 0.262 | 0.028 | 0.028 | 0.024 | 1.45 | 0.87 | 63 | 89 | same (12949) |

## lubm

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| query1 | 1.582 | 1.099 | 0.000 | 0.000 | 0.019 | 0.71 | - | 195 | 241 | same (4) |
| query2 | 1.600 | 1.085 | 0.000 | 0.032 | 0.092 | 0.72 | 2.88 | 216 | 285 | same (28) |
| query9 | 1.604 | 1.099 | 0.000 | 0.039 | 0.098 | 0.73 | 2.51 | 200 | 282 | same (2540) |
