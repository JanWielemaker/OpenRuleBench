# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-94-gfdf7c0733, RelWithDebInfo build
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Tabling: declared
- Runs: 3 per engine, 1 case(s) at a time, one core each, after screening 6 in parallel
- Limits: 120 s, 12 GB
- Load at start: 7.3
- Data seed: 1

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. It is the fairest number, as XSB creates indexes while loading and SWI-Prolog when they are first used by a query. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 61 | 50 | 0.70 | 1.31 | 5 | 10 | 0 |
| large-joins | 39 | 29 | 1.58 | 0.74 | 10 | 9 | 0 |
| stratified-negation | 10 | 10 | 0.97 | 1.83 | 0 | 0 | 0 |
| nonstratified-negation | 10 | 10 | 1.92 | 6.59 | 0 | 0 | 0 |
| compound-terms | 14 | 13 | 0.41 | 0.41 | 0 | 0 | 0 |
| indexing | 15 | 10 | 0.14 | 0.37 | 5 | 0 | 0 |
| wordnet | 15 | 15 | 3.92 | 3.17 | 0 | 0 | 0 |
| lubm | 3 | 3 | 3.92 | 3.79 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 140 compared cases: **0.96**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc/tc_d1000_parsize50000_cyc | 0.350 | 0.170 | 3.595 | 19.227 | 4.92 | 5.35 | 140 | 142 | same (1000000) |
| tc_bf/tc_d1000_parsize50000_cyc | 0.349 | 0.170 | 1.659 | 7.525 | 3.84 | 4.54 | 86 | 125 | same (1000) |
| tc_fb/tc_d1000_parsize50000_cyc | 0.349 | 0.169 | 0.004 | 0.023 | 0.54 | - | 23 | 33 | same (1000) |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 0.041 | 0.021 | 1.171 | 1.313 | 1.10 | 1.12 | 44 | 47 | same (250000) |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.042 | 0.021 | 0.971 | 0.732 | 0.74 | 0.75 | 31 | 43 | same (500) |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 0.040 | 0.021 | 1.272 | 0.817 | 0.64 | 0.64 | 31 | 50 | same (500) |
| tc/tc_d1000_parsize50000_nocyc | 0.362 | 0.169 | 1.010 | 5.643 | 4.24 | 5.59 | 82 | 93 | same (469825) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.365 | 0.170 | 0.329 | 0.278 | 0.65 | 0.85 | 41 | 48 | same (972) |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.366 | 0.167 | 0.004 | 0.024 | 0.52 | - | 23 | 33 | same (0) |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.042 | 0.021 | 0.740 | 0.873 | 1.15 | 1.18 | 38 | 40 | same (198760) |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.041 | 0.021 | 0.406 | 0.236 | 0.58 | 0.58 | 23 | 28 | same (455) |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.040 | 0.021 | 0.855 | 0.359 | 0.42 | 0.42 | 24 | 30 | same (448) |
| wine | 0.006 | 0.003 | 1.162 | 10.068 | 8.62 | 8.66 | 320 | 571 | same (89) |
| tc/tc_d1000_parsize250000_cyc | 2.366 | 0.981 | 19.285 | timeout | - | - | 221 | 245 | - |
| tc_bf/tc_d1000_parsize250000_cyc | 2.366 | 0.840 | 8.114 | 40.821 | 3.99 | 5.03 | 167 | 201 | same (1000) |
| tc_fb/tc_d1000_parsize250000_cyc | 2.393 | 0.836 | 0.023 | 0.126 | 0.40 | 5.46 | 53 | 85 | same (1000) |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.021 | 1.819 | 4.316 | 2.33 | 2.37 | 126 | 118 | same (1000000) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.020 | 1.376 | 1.260 | 0.90 | 0.92 | 72 | 103 | same (1000) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.021 | 1.912 | 1.460 | 0.76 | 0.76 | 73 | 111 | same (1000) |
| tc/tc_d1000_parsize250000_nocyc | 3.024 | 0.842 | 5.431 | 59.638 | 7.15 | 10.98 | 167 | 209 | same (497620) |
| tc_bf/tc_d1000_parsize250000_nocyc | 3.083 | 0.838 | 2.087 | 1.473 | 0.45 | 0.71 | 73 | 83 | same (993) |
| tc_fb/tc_d1000_parsize250000_nocyc | 3.056 | 0.836 | 0.046 | 0.165 | 0.32 | 3.59 | 53 | 85 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.040 | 0.020 | 0.562 | 0.903 | 1.53 | 1.61 | 74 | 79 | same (532318) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.040 | 0.020 | 0.036 | 0.026 | 0.62 | 0.73 | 20 | 26 | same (781) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.042 | 0.020 | 0.554 | 0.242 | 0.44 | 0.44 | 35 | 46 | same (751) |
| tc/tc_d1000_parsize500000_cyc | 11.475 | 1.875 | 43.666 | timeout | - | - | 326 | 387 | - |
| tc_bf/tc_d1000_parsize500000_cyc | 11.445 | 1.920 | 17.048 | timeout | - | - | 264 | 282 | - |
| tc_fb/tc_d1000_parsize500000_cyc | 11.547 | 1.670 | 0.052 | 0.266 | 0.17 | 5.12 | 91 | 151 | same (1000) |
| sg/sg_d500_parsize10000_sibsize2000_cyc | 0.079 | 0.041 | 4.063 | 3.422 | 0.84 | 0.84 | 46 | 50 | same (250000) |
| sg_bf/sg_d500_parsize10000_sibsize2000_cyc | 0.080 | 0.041 | 3.307 | 2.161 | 0.65 | 0.65 | 32 | 46 | same (500) |
| sg_fb/sg_d500_parsize10000_sibsize2000_cyc | 0.081 | 0.041 | 4.165 | 2.384 | 0.57 | 0.57 | 32 | 53 | same (500) |
| tc/tc_d1000_parsize500000_nocyc | 19.807 | 1.788 | 11.803 | timeout | - | - | 272 | 350 | - |
| tc_bf/tc_d1000_parsize500000_nocyc | 20.275 | 1.674 | 4.401 | 2.999 | 0.19 | 0.68 | 112 | 125 | same (1000) |
| tc_fb/tc_d1000_parsize500000_nocyc | 20.982 | 1.688 | 0.110 | 0.360 | 0.10 | 3.27 | 91 | 151 | same (1) |
| sg/sg_d500_parsize10000_sibsize2000_nocyc | 0.082 | 0.041 | 3.727 | 3.371 | 0.90 | 0.90 | 44 | 46 | same (232327) |
| sg_bf/sg_d500_parsize10000_sibsize2000_nocyc | 0.082 | 0.041 | 2.366 | 1.492 | 0.63 | 0.63 | 25 | 30 | same (487) |
| sg_fb/sg_d500_parsize10000_sibsize2000_nocyc | 0.082 | 0.041 | 4.329 | 1.993 | 0.46 | 0.46 | 26 | 32 | same (484) |
| tc/tc_d2000_parsize500000_cyc | 13.724 | 1.824 | timeout | timeout | - | - | 654 | 611 | - |
| tc_bf/tc_d2000_parsize500000_cyc | 7.319 | 1.871 | 43.211 | timeout | - | - | 432 | 512 | - |
| tc_fb/tc_d2000_parsize500000_cyc | 7.307 | 1.670 | 0.052 | 0.280 | 0.27 | 5.38 | 92 | 152 | same (2000) |
| sg/sg_d1000_parsize10000_sibsize2000_cyc | 0.080 | 0.040 | 5.396 | 10.667 | 1.96 | 1.98 | 128 | 121 | same (1000000) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_cyc | 0.078 | 0.040 | 4.204 | 3.242 | 0.77 | 0.77 | 74 | 105 | same (1000) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_cyc | 0.078 | 0.041 | 5.816 | 3.578 | 0.61 | 0.62 | 74 | 115 | same (1000) |
| tc/tc_d2000_parsize500000_nocyc | 11.928 | 1.964 | 53.450 | timeout | - | - | 435 | 478 | - |
| tc_bf/tc_d2000_parsize500000_nocyc | 11.720 | 1.668 | 9.098 | 5.997 | 0.37 | 0.66 | 173 | 186 | same (1995) |
| tc_fb/tc_d2000_parsize500000_nocyc | 12.155 | 1.680 | 0.125 | 0.370 | 0.17 | 2.96 | 91 | 151 | same (0) |
| sg/sg_d1000_parsize10000_sibsize2000_nocyc | 0.081 | 0.041 | 3.442 | 5.796 | 1.66 | 1.68 | 102 | 97 | same (768570) |
| sg_bf/sg_d1000_parsize10000_sibsize2000_nocyc | 0.083 | 0.040 | 1.371 | 0.837 | 0.60 | 0.61 | 40 | 48 | same (912) |
| sg_fb/sg_d1000_parsize10000_sibsize2000_nocyc | 0.078 | 0.041 | 3.485 | 1.546 | 0.45 | 0.44 | 47 | 57 | same (895) |
| tc/tc_d2000_parsize1000000_cyc | 52.891 | 3.640 | timeout | timeout | - | - | 668 | 893 | - |
| tc_bf/tc_d2000_parsize1000000_cyc | 52.756 | 3.654 | timeout | timeout | - | - | 492 | 680 | - |
| tc_fb/tc_d2000_parsize1000000_cyc | 40.861 | 3.380 | 0.104 | 0.590 | 0.10 | 5.67 | 168 | 283 | same (2000) |
| sg/sg_d500_parsize20000_sibsize4000_cyc | 0.168 | 0.082 | 14.883 | 10.702 | 0.72 | 0.72 | 50 | 56 | same (250000) |
| sg_bf/sg_d500_parsize20000_sibsize4000_cyc | 0.167 | 0.081 | 12.004 | 7.479 | 0.62 | 0.62 | 36 | 51 | same (500) |
| sg_fb/sg_d500_parsize20000_sibsize4000_cyc | 0.166 | 0.081 | 14.929 | 7.827 | 0.52 | 0.52 | 37 | 59 | same (500) |
| tc/tc_d2000_parsize1000000_nocyc | 103.612 | 3.721 | timeout | timeout | - | - | 413 | 763 | - |
| tc_bf/tc_d2000_parsize1000000_nocyc | 103.079 | 3.350 | timeout | 12.000 | - | - | 223 | 271 | - |
| tc_fb/tc_d2000_parsize1000000_nocyc | 72.321 | 3.366 | 0.292 | 0.786 | 0.06 | 2.69 | 168 | 282 | same (0) |
| sg/sg_d500_parsize20000_sibsize4000_nocyc | 0.167 | 0.080 | 14.646 | 12.366 | 0.84 | 0.84 | 49 | 53 | same (240424) |
| sg_bf/sg_d500_parsize20000_sibsize4000_nocyc | 0.167 | 0.081 | 11.614 | 8.062 | 0.69 | 0.69 | 28 | 34 | same (493) |
| sg_fb/sg_d500_parsize20000_sibsize4000_nocyc | 0.166 | 0.081 | 17.061 | 8.702 | 0.51 | 0.51 | 28 | 35 | same (490) |

## large-joins

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.023 | 0.168 | 5.323 | 3.570 | 0.70 | 0.67 | 84 | 98 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.024 | 0.169 | 0.128 | 0.124 | 1.92 | 0.97 | 62 | 92 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.024 | 0.168 | 0.010 | 0.016 | 5.42 | - | 28 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.024 | 0.168 | 0.004 | 0.019 | 6.68 | - | 21 | 28 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.022 | 0.168 | 0.000 | 0.010 | 8.09 | - | 21 | 27 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.023 | 0.167 | 0.000 | 0.007 | 7.55 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.023 | 0.169 | 1.687 | 0.414 | 0.34 | 0.25 | 21 | 28 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.024 | 0.168 | 0.017 | 0.014 | 4.43 | - | 21 | 27 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.021 | 0.168 | 0.001 | 0.007 | 7.61 | - | 21 | 27 | same (92) |
| join_duplicate_a/d1000_relsize10000_cyc | 0.335 | 0.168 | 16.190 | 8.342 | 0.51 | 0.52 | 21 | 27 | unchecked (xsb timeout) |
| join_duplicate_b1/d1000_relsize10000_cyc | 0.332 | 0.167 | 0.168 | 0.094 | 0.52 | 0.56 | 21 | 27 | same (4999710) |
| join_duplicate_b2/d1000_relsize10000_cyc | 0.332 | 0.168 | 0.016 | 0.015 | 0.52 | - | 21 | 26 | same (499985) |
| join2 | - | - | 0.550 | 0.609 | 1.11 | 1.11 | 228 | 336 | same (12380495) |
| dblp | 23.528 | 11.145 | 0.748 | 2.195 | 0.55 | 2.93 | 409 | 777 | same (4035) |
| mondial | 0.988 | 0.299 | 0.002 | 0.093 | 0.40 | - | 48 | 44 | same (888) |
| join_a/d1000_relsize50000_cyc | 0.149 | 0.950 | timeout | timeout | - | - | 71 | 87 | - |
| join_b1/d1000_relsize50000_cyc | 0.134 | 0.831 | 6.837 | 4.910 | 0.82 | 0.72 | 109 | 128 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.137 | 0.831 | 0.377 | 0.258 | 2.13 | 0.69 | 104 | 137 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.136 | 0.836 | 9.923 | 7.418 | 0.82 | 0.75 | 45 | 62 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.139 | 0.829 | 0.004 | 0.053 | 6.17 | - | 45 | 59 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.140 | 0.833 | 0.000 | 0.033 | 6.19 | - | 45 | 58 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.147 | 0.956 | timeout | timeout | - | - | 45 | 62 | - |
| join_fb_b1/d1000_relsize50000_cyc | 0.140 | 0.836 | 1.163 | 0.150 | 0.76 | 0.13 | 45 | 59 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.135 | 0.831 | 0.023 | 0.036 | 5.49 | 1.55 | 45 | 57 | same (944) |
| join_duplicate_a/d1000_relsize50000_cyc | 2.139 | 0.954 | timeout | timeout | - | - | 45 | 60 | - |
| join_duplicate_b1/d1000_relsize50000_cyc | 1.680 | 0.832 | 15.408 | 8.146 | 0.52 | 0.53 | 45 | 58 | unchecked (xsb timeout) |
| join_duplicate_b2/d1000_relsize50000_cyc | 1.696 | 0.830 | 0.309 | 0.203 | 0.52 | 0.66 | 45 | 56 | same (12500205) |
| join_a/d1000_relsize250000_cyc | 6.350 | 4.487 | timeout | timeout | - | - | 168 | 226 | - |
| join_b1/d1000_relsize250000_cyc | 5.925 | 4.484 | timeout | timeout | - | - | 230 | 279 | - |
| join_b2/d1000_relsize250000_cyc | 2.235 | 4.140 | 10.244 | 10.041 | 1.14 | 0.98 | 231 | 279 | same (1000000) |
| join_bf_a/d1000_relsize250000_cyc | 8.474 | 4.501 | timeout | timeout | - | - | 167 | 234 | - |
| join_bf_b1/d1000_relsize250000_cyc | 2.232 | 4.163 | 0.586 | 1.709 | 2.07 | 2.92 | 168 | 219 | same (1000) |
| join_bf_b2/d1000_relsize250000_cyc | 2.192 | 4.126 | 0.002 | 0.193 | 1.97 | - | 168 | 211 | same (1000) |
| join_fb_a/d1000_relsize250000_cyc | 8.502 | 4.518 | timeout | timeout | - | - | 168 | 231 | - |
| join_fb_b1/d1000_relsize250000_cyc | 8.669 | 4.160 | timeout | 8.195 | - | - | 168 | 216 | - |
| join_fb_b2/d1000_relsize250000_cyc | 2.198 | 4.136 | 1.158 | 0.192 | 1.28 | 0.17 | 168 | 208 | same (1000) |
| join_duplicate_a/d1000_relsize250000_cyc | 18.879 | 4.469 | timeout | timeout | - | - | 167 | 226 | - |
| join_duplicate_b1/d1000_relsize250000_cyc | 19.846 | 4.381 | timeout | timeout | - | - | 167 | 211 | - |
| join_duplicate_b2/d1000_relsize250000_cyc | 10.152 | 4.121 | 9.259 | 20.936 | 1.29 | 2.26 | 167 | 203 | unchecked (xsb timeout) |

## stratified-negation

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| sg/sg_d500_parsize5000_sibsize1000 | 0.040 | 0.020 | 1.395 | 1.779 | 1.26 | 1.28 | 107 | 160 | same (0) |
| win/win_upper50000 | 0.664 | 0.343 | 0.048 | 0.152 | 0.69 | 3.16 | 42 | 94 | same (33336) |
| sg/sg_d1000_parsize5000_sibsize1000 | 0.039 | 0.020 | 2.510 | 6.413 | 2.52 | 2.56 | 380 | 568 | same (0) |
| win/win_upper100000 | 1.349 | 0.679 | 0.121 | 0.336 | 0.69 | 2.77 | 69 | 169 | same (66670) |
| sg/sg_d500_parsize10000_sibsize2000 | 0.083 | 0.041 | 4.256 | 3.941 | 0.92 | 0.93 | 109 | 158 | same (0) |
| win/win_upper250000 | 3.375 | 1.711 | 0.413 | 0.910 | 0.69 | 2.20 | 151 | 388 | same (166669) |
| sg/sg_d1000_parsize10000_sibsize2000 | 0.080 | 0.040 | 6.315 | 13.116 | 2.06 | 2.08 | 382 | 573 | same (0) |
| win/win_upper500000 | 6.585 | 3.439 | 0.904 | 2.002 | 0.72 | 2.21 | 287 | 757 | same (333336) |
| sg/sg_d500_parsize20000_sibsize4000 | 0.162 | 0.081 | 14.794 | 11.144 | 0.75 | 0.75 | 113 | 159 | same (0) |
| win/win_upper1000000 | 13.352 | 6.841 | 1.949 | 4.176 | 0.72 | 2.14 | 560 | 1498 | same (666669) |

## nonstratified-negation

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| win/win_upper50000 | 0.331 | 0.171 | 0.045 | 0.381 | 1.47 | 8.48 | 83 | 315 | same (50000) |
| magicset/ms_d1000_relsize10000 | 0.150 | 0.076 | 0.299 | 1.188 | 2.85 | 3.97 | 406 | 304 | same (0) |
| win/win_upper100000 | 0.662 | 0.340 | 0.093 | 0.809 | 1.52 | 8.70 | 155 | 601 | same (100000) |
| magicset/ms_d1000_relsize50000 | 0.666 | 0.342 | 0.320 | 1.237 | 1.60 | 3.87 | 409 | 328 | same (0) |
| win/win_upper250000 | 1.659 | 0.859 | 0.233 | 2.432 | 1.74 | 10.44 | 376 | 1531 | same (250000) |
| magicset/ms_d5000_relsize100000 | 1.421 | 0.719 | 8.043 | 30.790 | 3.33 | 3.83 | 12313 | 6852 | same (0) |
| win/win_upper500000 | 3.416 | 1.695 | 0.477 | 7.901 | 2.47 | 16.56 | 746 | 3054 | same (500000) |
| magicset/ms_d1000_relsize250000 | 3.334 | 1.670 | 0.405 | 1.592 | 0.87 | 3.93 | 428 | 427 | same (0) |
| win/win_upper1000000 | 6.553 | 3.408 | 0.984 | 13.041 | 2.18 | 13.25 | 1486 | 6071 | same (1000000) |
| magicset/ms_d5000_relsize500000 | 6.764 | 3.375 | 8.361 | 33.318 | 2.42 | 3.98 | 12347 | 7042 | same (0) |

## compound-terms

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| queens/queens8 | - | - | 0.001 | 0.001 | - | - | 19 | 19 | same (92) |
| puzzle16/steps14 | - | - | 0.980 | 0.383 | 0.39 | 0.39 | 35 | 29 | - |
| bitrev/length16 | - | - | 1.571 | 0.541 | 0.34 | 0.34 | 84 | 156 | same (65536) |
| queens/queens10 | - | - | 0.026 | 0.033 | 1.26 | 1.26 | 19 | 19 | same (724) |
| puzzle16/steps16 | - | - | 1.708 | 0.634 | 0.37 | 0.37 | 50 | 34 | - |
| bitrev/length17 | - | - | 3.898 | 1.176 | 0.30 | 0.30 | 153 | 294 | same (131072) |
| queens/queens12 | - | - | 0.811 | 1.018 | 1.25 | 1.25 | 19 | 19 | same (14200) |
| puzzle16/steps18 | - | - | 3.538 | 1.218 | 0.34 | 0.34 | 82 | 48 | - |
| bitrev/length18 | - | - | 11.000 | 2.622 | 0.24 | 0.24 | 314 | 570 | same (262144) |
| queens/queens14 | - | - | 30.260 | 39.691 | 1.31 | 1.31 | 19 | 19 | same (365596) |
| puzzle16/steps20 | - | - | 6.072 | 2.097 | 0.35 | 0.35 | 124 | 71 | - |
| bitrev/length19 | - | - | 30.047 | 5.520 | 0.18 | 0.18 | 615 | 1120 | same (524288) |
| puzzle16/steps22 | - | - | 13.675 | 4.602 | 0.34 | 0.34 | 248 | 128 | - |
| bitrev/length20 | - | - | 67.080 | 11.909 | 0.18 | 0.18 | 1181 | 2218 | same (1048576) |

## indexing

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| test/upper50000_pattern(1,i) | 0.272 | 0.013 | timeout | 0.027 | - | - | 23 | 30 | - |
| test/upper50000_pattern(i,1) | 0.252 | 0.013 | 0.065 | 0.026 | 0.12 | 0.39 | 25 | 30 | - |
| test/upper50000_pattern(i,i) | 0.247 | 0.014 | 0.064 | 0.028 | 0.13 | 0.44 | 24 | 32 | - |
| test/upper100000_pattern(1,i) | 0.555 | 0.026 | timeout | 0.055 | - | - | 28 | 42 | - |
| test/upper100000_pattern(i,1) | 0.507 | 0.026 | 0.134 | 0.053 | 0.12 | 0.40 | 30 | 42 | - |
| test/upper100000_pattern(i,i) | 0.503 | 0.028 | 0.140 | 0.059 | 0.14 | 0.42 | 30 | 46 | - |
| test/upper250000_pattern(1,i) | 1.425 | 0.065 | timeout | 0.178 | - | - | 44 | 74 | - |
| test/upper250000_pattern(i,1) | 1.215 | 0.065 | 0.453 | 0.171 | 0.14 | 0.38 | 52 | 74 | - |
| test/upper250000_pattern(i,i) | 1.227 | 0.074 | 0.425 | 0.187 | 0.16 | 0.44 | 52 | 82 | - |
| test/upper500000_pattern(1,i) | 3.031 | 0.130 | timeout | 0.410 | - | - | 46 | 130 | - |
| test/upper500000_pattern(i,1) | 2.460 | 0.130 | 1.108 | 0.378 | 0.14 | 0.34 | 93 | 130 | - |
| test/upper500000_pattern(i,i) | 2.445 | 0.148 | 1.106 | 0.421 | 0.16 | 0.38 | 94 | 146 | - |
| test/upper1000000_pattern(1,i) | 5.536 | 0.265 | timeout | 0.866 | - | - | 44 | 241 | - |
| test/upper1000000_pattern(i,1) | 4.953 | 0.268 | 3.118 | 0.816 | 0.13 | 0.26 | 164 | 241 | - |
| test/upper1000000_pattern(i,i) | 4.904 | 0.304 | 3.008 | 0.933 | 0.16 | 0.31 | 164 | 273 | - |

## wordnet

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| SameSynset | 0.176 | 0.782 | 0.073 | 0.190 | 3.89 | 2.60 | 61 | 90 | same (558996) |
| AllGlosses | 0.369 | 1.226 | 0.047 | 0.200 | 3.33 | 4.26 | 89 | 124 | same (223716) |
| AllDirectHypernyms | 0.220 | 1.051 | 0.084 | 0.212 | 4.12 | 2.52 | 78 | 105 | same (329402) |
| AllHypernyms | 0.226 | 1.042 | 0.374 | 0.495 | 2.57 | 1.32 | 154 | 201 | same (2323413) |
| AllDirectHyponyms | 0.223 | 1.046 | 0.124 | 0.222 | 3.65 | 1.79 | 78 | 103 | same (329402) |
| AllHyponyms | 0.222 | 1.053 | 0.614 | 0.567 | 1.93 | 0.92 | 135 | 186 | same (2323413) |
| AllDirectMeronyms | 0.178 | 0.821 | 0.038 | 0.181 | 4.66 | 4.77 | 64 | 92 | same (60486) |
| AllMeronyms | 0.178 | 0.816 | 0.122 | 0.295 | 3.71 | 2.42 | 88 | 117 | same (487501) |
| AllDirectHolonyms | 0.174 | 0.816 | 0.030 | 0.180 | 4.89 | 6.01 | 64 | 92 | same (60486) |
| AllHolonyms | 0.171 | 0.813 | 0.088 | 0.292 | 4.31 | 3.32 | 93 | 122 | same (487501) |
| AllDirectTroponyms | 0.169 | 0.780 | 0.014 | 0.176 | 5.22 | - | 61 | 90 | same (2352) |
| AllTroponyms | 0.171 | 0.780 | 0.029 | 0.261 | 5.11 | 9.00 | 86 | 114 | same (2653) |
| AllDirectAdjectiveClusters | 0.183 | 0.843 | 0.040 | 0.188 | 4.63 | 4.70 | 65 | 93 | same (50746) |
| AllAdjectiveClusters | 0.180 | 0.842 | 0.141 | 0.352 | 3.74 | 2.50 | 100 | 130 | same (688452) |
| AllAntonyms | 0.173 | 0.796 | 0.027 | 0.187 | 4.91 | 6.92 | 63 | 93 | same (12949) |

## lubm

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| query1 | 1.598 | 6.212 | 0.000 | 0.094 | 3.95 | - | 196 | 244 | same (4) |
| query2 | 1.610 | 6.279 | 0.031 | 0.104 | 3.90 | 3.37 | 216 | 285 | same (28) |
| query9 | 1.592 | 6.238 | 0.039 | 0.166 | 3.93 | 4.26 | 200 | 282 | same (2540) |
