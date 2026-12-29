# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-134-gdb98e723d, PGO build
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Programs: tuned
- Tabling: declared
- Runs: 1 per engine, 2 case(s) at a time, one core each
- Limits: 600 s, 16 GB
- Load at start: 1.6
- Data seed: 1

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. XSB creates indexes while loading. SWI-Prolog normally does so when a query first needs them. Here, it creates the indexes the query needs at the end of loading: "index SWI" is the part of "load SWI" this takes. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 10 | 10 | 0.06 | 0.73 | 0 | 0 | 0 |
| large-joins | 36 | 36 | 0.70 | 0.52 | 0 | 0 | 0 |
| indexing | 15 | 15 | 0.11 | 0.29 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 61 compared cases: **0.30**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc_bf/tc_d1000_parsize50000_cyc | 0.049 | 0.050 | 0.002 | 0.003 | 0.003 | 1.02 | - | 22 | 28 | same (1000) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.076 | 0.050 | 0.003 | 0.003 | 0.003 | 0.68 | - | 22 | 28 | same (972) |
| tc_bf/tc_d1000_parsize250000_cyc | 1.183 | 0.173 | 0.013 | 0.016 | 0.018 | 0.16 | - | 53 | 68 | same (1000) |
| tc_bf/tc_d1000_parsize250000_nocyc | 2.071 | 0.171 | 0.013 | 0.036 | 0.018 | 0.09 | - | 53 | 68 | same (993) |
| tc_bf/tc_d1000_parsize500000_cyc | 11.585 | 0.332 | 0.026 | 0.039 | 0.037 | 0.03 | 0.96 | 91 | 118 | same (1000) |
| tc_bf/tc_d1000_parsize500000_nocyc | 24.661 | 0.336 | 0.028 | 0.088 | 0.038 | 0.02 | 0.43 | 91 | 118 | same (1000) |
| tc_bf/tc_d2000_parsize500000_cyc | 8.553 | 0.348 | 0.027 | 0.028 | 0.039 | 0.05 | 1.41 | 91 | 118 | same (2000) |
| tc_bf/tc_d2000_parsize500000_nocyc | 14.599 | 0.342 | 0.027 | 0.088 | 0.041 | 0.03 | 0.46 | 91 | 118 | same (1995) |
| tc_bf/tc_d2000_parsize1000000_cyc | 36.676 | 0.680 | 0.053 | 0.062 | 0.080 | 0.02 | 1.28 | 167 | 218 | same (2000) |
| tc_bf/tc_d2000_parsize1000000_nocyc | 76.026 | 0.679 | 0.054 | 0.185 | 0.083 | 0.01 | 0.45 | 167 | 218 | same (1999) |

## large-joins

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.022 | 0.036 | 0.001 | 2.638 | 1.350 | 0.52 | 0.51 | 120 | 164 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.020 | 0.034 | 0.001 | 0.108 | 0.072 | 0.83 | 0.67 | 67 | 88 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.000 | 0.009 | 0.010 | 1.43 | - | 28 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.023 | 0.037 | 0.002 | 0.004 | 0.008 | 1.67 | - | 24 | 34 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.022 | 0.035 | 0.001 | 0.000 | 0.001 | 1.61 | - | 21 | 26 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.024 | 0.035 | 0.001 | 0.000 | 0.001 | 1.46 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.024 | 0.036 | 0.002 | 0.111 | 0.092 | 0.95 | 0.82 | 62 | 89 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.019 | 0.035 | 0.001 | 0.021 | 0.013 | 1.19 | - | 27 | 37 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.022 | 0.035 | 0.001 | 0.002 | 0.001 | 1.49 | - | 21 | 26 | same (92) |
| join_duplicate_a/d1000_relsize10000_cyc | 0.022 | 0.036 | 0.001 | 12.662 | 7.402 | 0.59 | 0.58 | 471 | 728 | same (1000000) |
| join_duplicate_b1/d1000_relsize10000_cyc | 0.023 | 0.035 | 0.001 | 0.517 | 0.509 | 1.01 | 0.99 | 222 | 357 | same (639740) |
| join_duplicate_b2/d1000_relsize10000_cyc | 0.022 | 0.034 | 0.000 | 0.050 | 0.068 | 1.43 | 1.36 | 51 | 72 | same (95899) |
| join_a/d1000_relsize50000_cyc | 0.135 | 0.169 | 0.008 | 73.961 | 19.548 | 0.27 | 0.26 | 224 | 308 | same (1000000) |
| join_b1/d1000_relsize50000_cyc | 0.134 | 0.159 | 0.004 | 2.240 | 1.502 | 0.70 | 0.67 | 146 | 200 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.141 | 0.157 | 0.002 | 0.459 | 0.280 | 0.73 | 0.61 | 105 | 136 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.140 | 0.164 | 0.009 | 0.111 | 0.118 | 1.12 | 1.06 | 83 | 125 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.140 | 0.162 | 0.005 | 0.002 | 0.005 | 1.18 | - | 46 | 59 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.140 | 0.159 | 0.003 | 0.001 | 0.003 | 1.14 | - | 45 | 58 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.135 | 0.166 | 0.009 | 1.954 | 1.561 | 0.83 | 0.80 | 139 | 206 | same (1000) |
| join_fb_b1/d1000_relsize50000_cyc | 0.139 | 0.160 | 0.006 | 0.833 | 0.297 | 0.47 | 0.36 | 97 | 138 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.138 | 0.159 | 0.004 | 0.025 | 0.004 | 1.00 | - | 45 | 56 | same (944) |
| join_duplicate_a/d1000_relsize50000_cyc | 0.133 | 0.164 | 0.008 | 327.501 | 99.184 | 0.30 | 0.30 | 893 | 1305 | same (1000000) |
| join_duplicate_b1/d1000_relsize50000_cyc | 0.145 | 0.165 | 0.004 | 10.480 | 8.063 | 0.77 | 0.77 | 504 | 786 | same (1000000) |
| join_duplicate_b2/d1000_relsize50000_cyc | 0.138 | 0.156 | 0.002 | 2.044 | 1.451 | 0.74 | 0.71 | 299 | 460 | same (927692) |
| join_a/d1000_relsize250000_cyc | 2.326 | 0.807 | 0.047 | 97.181 | 34.183 | 0.35 | 0.35 | 352 | 470 | same (1000000) |
| join_b1/d1000_relsize250000_cyc | 2.247 | 0.795 | 0.025 | 20.701 | 13.945 | 0.64 | 0.67 | 271 | 349 | same (1000000) |
| join_b2/d1000_relsize250000_cyc | 2.237 | 0.771 | 0.012 | 10.168 | 5.510 | 0.51 | 0.54 | 231 | 279 | same (1000000) |
| join_bf_a/d1000_relsize250000_cyc | 2.280 | 0.817 | 0.058 | 2.253 | 2.044 | 0.63 | 0.91 | 208 | 299 | same (1000) |
| join_bf_b1/d1000_relsize250000_cyc | 2.227 | 0.797 | 0.035 | 0.019 | 0.036 | 0.37 | - | 168 | 222 | same (1000) |
| join_bf_b2/d1000_relsize250000_cyc | 2.263 | 0.785 | 0.025 | 0.002 | 0.019 | 0.36 | - | 167 | 214 | same (1000) |
| join_fb_a/d1000_relsize250000_cyc | 3.668 | 0.862 | 0.073 | 22.322 | 15.045 | 0.61 | 0.67 | 264 | 373 | same (1000) |
| join_fb_b1/d1000_relsize250000_cyc | 3.888 | 0.825 | 0.043 | 15.982 | 6.022 | 0.34 | 0.38 | 223 | 295 | same (1000) |
| join_fb_b2/d1000_relsize250000_cyc | 3.119 | 0.807 | 0.028 | 1.347 | 0.022 | 0.19 | 0.02 | 168 | 207 | same (1000) |
| join_duplicate_a/d1000_relsize250000_cyc | 4.427 | 0.806 | 0.046 | 469.045 | 170.193 | 0.36 | 0.36 | 1043 | 1478 | same (1000000) |
| join_duplicate_b1/d1000_relsize250000_cyc | 6.280 | 0.818 | 0.024 | 121.079 | 70.824 | 0.56 | 0.58 | 640 | 945 | same (1000000) |
| join_duplicate_b2/d1000_relsize250000_cyc | 2.175 | 0.791 | 0.012 | 47.223 | 29.165 | 0.61 | 0.62 | 439 | 617 | same (1000000) |

## indexing

| case | load XSB | load SWI | index SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|
| test/upper50000_pattern(1,i) | 0.246 | 0.011 | 0.000 | 0.074 | 0.022 | 0.10 | 0.29 | 25 | 30 | - |
| test/upper50000_pattern(i,1) | 0.246 | 0.011 | 0.000 | 0.066 | 0.020 | 0.10 | 0.30 | 25 | 30 | - |
| test/upper50000_pattern(i,i) | 0.258 | 0.012 | 0.000 | 0.079 | 0.021 | 0.10 | 0.27 | 25 | 32 | - |
| test/upper100000_pattern(1,i) | 0.498 | 0.021 | 0.000 | 0.147 | 0.043 | 0.10 | 0.29 | 31 | 42 | - |
| test/upper100000_pattern(i,1) | 0.494 | 0.021 | 0.000 | 0.156 | 0.041 | 0.10 | 0.26 | 30 | 42 | - |
| test/upper100000_pattern(i,i) | 0.508 | 0.023 | 0.000 | 0.147 | 0.045 | 0.10 | 0.31 | 31 | 46 | - |
| test/upper250000_pattern(1,i) | 1.269 | 0.054 | 0.000 | 0.465 | 0.145 | 0.11 | 0.31 | 52 | 74 | - |
| test/upper250000_pattern(i,1) | 1.241 | 0.053 | 0.000 | 0.452 | 0.138 | 0.11 | 0.31 | 52 | 74 | - |
| test/upper250000_pattern(i,i) | 1.249 | 0.061 | 0.000 | 0.428 | 0.152 | 0.13 | 0.35 | 52 | 82 | - |
| test/upper500000_pattern(1,i) | 2.535 | 0.108 | 0.000 | 1.160 | 0.341 | 0.12 | 0.29 | 94 | 129 | - |
| test/upper500000_pattern(i,1) | 2.505 | 0.106 | 0.000 | 1.112 | 0.322 | 0.12 | 0.29 | 94 | 130 | - |
| test/upper500000_pattern(i,i) | 2.561 | 0.118 | 0.000 | 1.129 | 0.354 | 0.13 | 0.31 | 94 | 145 | - |
| test/upper1000000_pattern(1,i) | 4.954 | 0.232 | 0.000 | 3.225 | 0.759 | 0.12 | 0.24 | 164 | 240 | - |
| test/upper1000000_pattern(i,1) | 5.149 | 0.234 | 0.000 | 3.071 | 0.703 | 0.11 | 0.23 | 164 | 241 | - |
| test/upper1000000_pattern(i,i) | 5.049 | 0.245 | 0.000 | 3.096 | 0.788 | 0.13 | 0.25 | 164 | 272 | - |
