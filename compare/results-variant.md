# XSB versus SWI-Prolog on OpenRuleBench

- XSB: XSB Version 5.1.0 (Green Tea) of October 3, 2026 [x86_64-pc-linux-gnu 64 bits; mode: optimal; engine: slg-wam; scheduling: local]
- SWI-Prolog: 11.1.2-111-gb872c03c3, RelWithDebInfo build
- CPU: AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
- Tabling: variant
- Runs: 3 per engine, 1 case(s) at a time, one core each, after screening 6 in parallel
- Limits: 120 s, 12 GB
- Load at start: 2.3
- Data seed: 1

Times are CPU seconds (median). SWI/XSB is a ratio of times: below 1, SWI-Prolog is faster. The total is load + query. It is the fairest number, as XSB creates indexes while loading and SWI-Prolog when they are first used by a query. No ratio is given if a time is below 0.02 s.

## Summary

| test | cases | compared | SWI/XSB total | SWI/XSB query | not completed XSB | not completed SWI | answers differ |
|---|--:|--:|--:|--:|--:|--:|--:|
| recursion | 25 | 25 | 0.64 | 0.90 | 0 | 0 | 0 |
| large-joins | 24 | 21 | 1.04 | 0.60 | 3 | 3 | 0 |
| stratified-negation | 2 | 2 | 0.89 | 0.90 | 0 | 0 | 0 |

Geometric mean of the SWI/XSB total ratio over the 48 compared cases: **0.80**. Cases that did not complete on both engines are not in the means.

## recursion

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| tc/tc_d1000_parsize50000_cyc | 0.342 | 0.145 | 5.206 | 3.134 | 0.59 | 0.60 | 127 | 178 | same (1000000) |
| tc_bf/tc_d1000_parsize50000_cyc | 0.345 | 0.146 | 1.616 | 0.996 | 0.58 | 0.62 | 86 | 127 | same (1000) |
| tc_fb/tc_d1000_parsize50000_cyc | 0.345 | 0.145 | 0.004 | 0.023 | 0.48 | - | 22 | 33 | same (1000) |
| sg/sg_d500_parsize5000_sibsize1000_cyc | 0.039 | 0.018 | 2.117 | 1.449 | 0.68 | 0.68 | 41 | 60 | same (250000) |
| sg_bf/sg_d500_parsize5000_sibsize1000_cyc | 0.041 | 0.018 | 0.945 | 0.736 | 0.77 | 0.78 | 31 | 43 | same (500) |
| sg_fb/sg_d500_parsize5000_sibsize1000_cyc | 0.039 | 0.018 | 1.256 | 0.827 | 0.65 | 0.66 | 31 | 50 | same (500) |
| tc/tc_d1000_parsize50000_nocyc | 0.356 | 0.147 | 0.871 | 1.215 | 1.11 | 1.40 | 68 | 87 | same (469825) |
| tc_bf/tc_d1000_parsize50000_nocyc | 0.364 | 0.145 | 0.325 | 0.276 | 0.62 | 0.85 | 41 | 48 | same (972) |
| tc_fb/tc_d1000_parsize50000_nocyc | 0.362 | 0.143 | 0.004 | 0.024 | 0.46 | - | 22 | 33 | same (0) |
| sg/sg_d500_parsize5000_sibsize1000_nocyc | 0.040 | 0.018 | 1.200 | 0.728 | 0.60 | 0.61 | 35 | 43 | same (198760) |
| sg_bf/sg_d500_parsize5000_sibsize1000_nocyc | 0.041 | 0.018 | 0.413 | 0.234 | 0.55 | 0.57 | 23 | 28 | same (455) |
| sg_fb/sg_d500_parsize5000_sibsize1000_nocyc | 0.042 | 0.018 | 0.847 | 0.358 | 0.42 | 0.42 | 24 | 30 | same (448) |
| wine | 0.005 | 0.002 | 9.589 | 67.551 | 7.04 | 7.04 | 8278 | 11897 | same (89) |
| tc/tc_d1000_parsize250000_cyc | 2.360 | 0.722 | 27.376 | 14.325 | 0.51 | 0.52 | 212 | 254 | same (1000000) |
| tc_bf/tc_d1000_parsize250000_cyc | 2.364 | 0.725 | 8.080 | 3.884 | 0.44 | 0.48 | 167 | 211 | same (1000) |
| tc_fb/tc_d1000_parsize250000_cyc | 2.339 | 0.724 | 0.024 | 0.127 | 0.36 | 5.30 | 53 | 85 | same (1000) |
| sg/sg_d1000_parsize5000_sibsize1000_cyc | 0.041 | 0.018 | 3.275 | 2.392 | 0.73 | 0.73 | 113 | 150 | same (1000000) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_cyc | 0.040 | 0.018 | 1.365 | 1.280 | 0.92 | 0.94 | 72 | 103 | same (1000) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_cyc | 0.038 | 0.018 | 1.932 | 1.465 | 0.75 | 0.76 | 72 | 109 | same (1000) |
| tc/tc_d1000_parsize250000_nocyc | 3.079 | 0.729 | 6.076 | 7.895 | 0.94 | 1.30 | 101 | 128 | same (497620) |
| tc_bf/tc_d1000_parsize250000_nocyc | 3.123 | 0.714 | 2.061 | 1.467 | 0.42 | 0.71 | 73 | 83 | same (993) |
| tc_fb/tc_d1000_parsize250000_nocyc | 3.067 | 0.712 | 0.036 | 0.162 | 0.28 | 4.51 | 53 | 85 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000_nocyc | 0.040 | 0.018 | 0.856 | 0.553 | 0.64 | 0.65 | 65 | 84 | same (532318) |
| sg_bf/sg_d1000_parsize5000_sibsize1000_nocyc | 0.042 | 0.018 | 0.036 | 0.026 | 0.59 | 0.73 | 20 | 26 | same (781) |
| sg_fb/sg_d1000_parsize5000_sibsize1000_nocyc | 0.040 | 0.018 | 0.561 | 0.240 | 0.43 | 0.43 | 35 | 46 | same (751) |

## large-joins

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| join_a/d1000_relsize10000_cyc | 0.024 | 0.052 | 4.714 | 4.252 | 0.91 | 0.90 | 76 | 98 | same (1000000) |
| join_b1/d1000_relsize10000_cyc | 0.023 | 0.052 | 0.098 | 0.122 | 1.44 | 1.25 | 57 | 93 | same (639740) |
| join_b2/d1000_relsize10000_cyc | 0.022 | 0.052 | 0.008 | 0.012 | 2.13 | - | 27 | 36 | same (95899) |
| join_bf_a/d1000_relsize10000_cyc | 0.022 | 0.052 | 0.003 | 0.010 | 2.46 | - | 21 | 27 | same (1000) |
| join_bf_b1/d1000_relsize10000_cyc | 0.023 | 0.052 | 0.000 | 0.004 | 2.42 | - | 21 | 27 | same (660) |
| join_bf_b2/d1000_relsize10000_cyc | 0.023 | 0.052 | 0.000 | 0.002 | 2.38 | - | 21 | 26 | same (103) |
| join_fb_a/d1000_relsize10000_cyc | 0.024 | 0.052 | 1.743 | 0.455 | 0.29 | 0.26 | 21 | 28 | same (1000) |
| join_fb_b1/d1000_relsize10000_cyc | 0.023 | 0.051 | 0.017 | 0.009 | 1.52 | - | 21 | 27 | same (607) |
| join_fb_b2/d1000_relsize10000_cyc | 0.023 | 0.052 | 0.002 | 0.004 | 2.35 | - | 21 | 27 | same (92) |
| join_duplicate_a/d1000_relsize10000_cyc | 0.330 | 0.146 | 15.967 | 8.219 | 0.51 | 0.51 | 21 | 27 | unchecked (xsb timeout) |
| join_duplicate_b1/d1000_relsize10000_cyc | 0.329 | 0.144 | 0.167 | 0.092 | 0.48 | 0.55 | 21 | 27 | same (4999710) |
| join_duplicate_b2/d1000_relsize10000_cyc | 0.327 | 0.144 | 0.016 | 0.014 | 0.46 | - | 21 | 26 | same (499985) |
| join_a/d1000_relsize50000_cyc | 0.137 | 0.261 | timeout | timeout | - | - | 71 | 88 | - |
| join_b1/d1000_relsize50000_cyc | 0.137 | 0.244 | 6.084 | 5.821 | 0.98 | 0.96 | 101 | 128 | same (1000000) |
| join_b2/d1000_relsize50000_cyc | 0.138 | 0.241 | 0.307 | 0.228 | 1.06 | 0.74 | 97 | 136 | same (927692) |
| join_bf_a/d1000_relsize50000_cyc | 0.133 | 0.243 | 9.528 | 10.332 | 1.09 | 1.08 | 45 | 61 | same (1000) |
| join_bf_b1/d1000_relsize50000_cyc | 0.139 | 0.243 | 0.004 | 0.022 | 1.85 | - | 45 | 58 | same (1000) |
| join_bf_b2/d1000_relsize50000_cyc | 0.137 | 0.242 | 0.000 | 0.012 | 1.86 | - | 45 | 56 | same (937) |
| join_fb_a/d1000_relsize50000_cyc | 0.149 | 0.256 | timeout | timeout | - | - | 45 | 62 | - |
| join_fb_b1/d1000_relsize50000_cyc | 0.134 | 0.244 | 1.125 | 0.135 | 0.30 | 0.12 | 45 | 59 | same (1000) |
| join_fb_b2/d1000_relsize50000_cyc | 0.134 | 0.242 | 0.024 | 0.021 | 1.67 | 0.88 | 45 | 57 | same (944) |
| join_duplicate_a/d1000_relsize50000_cyc | 2.076 | 0.749 | timeout | timeout | - | - | 45 | 60 | - |
| join_duplicate_b1/d1000_relsize50000_cyc | 1.691 | 0.724 | 15.005 | 8.129 | 0.53 | 0.54 | 45 | 58 | unchecked (xsb timeout) |
| join_duplicate_b2/d1000_relsize50000_cyc | 1.661 | 0.719 | 0.316 | 0.200 | 0.47 | 0.63 | 45 | 56 | same (12500205) |

## stratified-negation

| case | load XSB | load SWI | query XSB | query SWI | SWI/XSB total | SWI/XSB query | MB XSB | MB SWI | answers |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|
| sg/sg_d500_parsize5000_sibsize1000 | 0.040 | 0.018 | 2.325 | 1.798 | 0.77 | 0.77 | 99 | 173 | same (0) |
| sg/sg_d1000_parsize5000_sibsize1000 | 0.038 | 0.018 | 3.938 | 4.088 | 1.03 | 1.04 | 344 | 604 | same (0) |
