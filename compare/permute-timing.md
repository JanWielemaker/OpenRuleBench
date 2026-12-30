# All formulations of the same rules

126 formulations, limits: 60 seconds and 6 GB, 2 jobs at a time.

Time is the CPU time of the process. Mean is the weighted geometric mean, where a failure counts as 10 (or 2) times the limit.

| engine | completed | timeout | error | wrong | n/a | mean (x10) | mean (x2) |
|---|---:|---:|---:|---:|---:|---:|---:|
| souffle-c | 99% | 1 | 0 | 0 | 0 | 0.57 | 0.56 |
| swi | 100% | 0 | 0 | 0 | 0 | 0.57 | 0.57 |
| flowlog | 100% | 0 | 0 | 0 | 0 | 0.67 | 0.67 |
| souffle | 98% | 2 | 0 | 0 | 0 | 0.68 | 0.66 |
| xsb | 98% | 2 | 0 | 0 | 0 | 0.81 | 0.78 |
| yap | 92% | 9 | 0 | 0 | 0 | 0.98 | 0.86 |
| picat | 97% | 3 | 0 | 0 | 0 | 1.39 | 1.33 |
| clingo | 94% | 6 | 0 | 0 | 0 | 2.83 | 2.59 |
| jena | 89% | 24 | 0 | 0 | 0 | 4.48 | 3.75 |
| nemo | 94% | 0 | 6 | 0 | 0 | 4.57 | 4.18 |
| ciao | 94% | 6 | 0 | 0 | 0 | 5.31 | 4.86 |
| drools | 67% | 48 | 24 | 0 | 0 | 40.90 | 23.92 |

## Performance profile

Percentage (weighted) solved within a factor of the fastest engine for the same formulation. Times below 0.1 s count as that.

| engine | 1x | 1.5x | 2x | 5x | 10x | 20x | 50x | 100x | 1000x |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| xsb | 26 | 35 | 49 | 95 | 97 | 98 | 98 | 98 | 98 |
| swi | 33 | 55 | 70 | 99 | 100 | 100 | 100 | 100 | 100 |
| clingo | 11 | 11 | 11 | 45 | 74 | 78 | 84 | 91 | 94 |
| picat | 3 | 6 | 21 | 78 | 90 | 94 | 97 | 97 | 97 |
| ciao | 0 | 0 | 0 | 11 | 23 | 76 | 91 | 91 | 94 |
| yap | 13 | 30 | 45 | 91 | 92 | 92 | 92 | 92 | 92 |
| souffle | 31 | 48 | 65 | 94 | 98 | 98 | 98 | 98 | 98 |
| souffle-c | 48 | 63 | 71 | 99 | 99 | 99 | 99 | 99 | 99 |
| nemo | 11 | 11 | 11 | 32 | 37 | 65 | 84 | 88 | 94 |
| flowlog | 63 | 73 | 78 | 84 | 89 | 95 | 99 | 100 | 100 |
| jena | 0 | 0 | 0 | 16 | 50 | 80 | 88 | 89 | 89 |
| drools | 0 | 0 | 0 | 0 | 0 | 12 | 40 | 58 | 67 |

## Effect of the formulation

Best / median / worst time in seconds, `-` is a failure. The last line is the best formulation.

### tc-ff, tc_d1000_parsize50000_cyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 3.23 | 2.29 | 8.65 | 4.99 | 6.61 | 2.70 | 1.30 | 0.77 | 8.03 | 1.80 | 31.70 | - |
| median | 7.14 | 4.89 | 8.70 | 6.46 | 13.41 | - | 4.72 | 4.51 | 24.87 | 3.05 | 54.10 | - |
| worst | - | 46.97 | - | - | - | - | 36.07 | 18.91 | - | 50.08 | - | - |
| | left | left | right | right-swap | right-swap | right-swap | right | right | left-swap | right | right-swap |  |

### tc-bf, tc_d1000_parsize50000_cyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.08 | 0.07 | 8.57 | 0.97 | 2.73 | 0.20 | 0.02 | 0.01 | 7.82 | 1.70 | 0.70 | - |
| median | 3.95 | 4.94 | 8.99 | 6.82 | 27.72 | - | 3.80 | 3.58 | 24.16 | 3.07 | 30.47 | - |
| worst | - | 47.54 | - | - | - | - | - | - | - | 50.75 | - | - |
| | left | left | right | left | left | left-swap | left | left | left-swap | right | left |  |

### tc-fb, tc_d1000_parsize50000_cyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.08 | 0.07 | 8.65 | 0.99 | 2.66 | 0.21 | 0.02 | 0.01 | 7.71 | 1.71 | 0.70 | - |
| median | 3.80 | 2.33 | 8.77 | 6.76 | 25.48 | - | 2.37 | 2.46 | 24.70 | 3.08 | 36.89 | - |
| worst | 38.99 | 31.39 | - | - | - | - | - | 43.08 | - | 50.90 | - | - |
| | right-swap | right-swap | right | right-swap | right-swap | right-swap | right-swap | right-swap | left | right | right-swap |  |

### tc-ff, tc_d1000_parsize50000_nocyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.96 | 0.92 | 2.55 | 1.89 | 3.95 | 0.93 | 0.50 | 0.34 | 2.31 | 0.63 | 6.94 | 19.42 |
| median | 3.41 | 1.38 | 2.64 | 1.93 | 5.40 | 1.96 | 1.29 | 1.25 | 4.49 | 0.96 | 11.39 | 20.93 |
| worst | 11.92 | 8.28 | 20.48 | 11.32 | 20.82 | 9.90 | 4.58 | 2.66 | 23.26 | 6.94 | - | - |
| | left | right | right-swap | left | left | left | right | right | left-swap | right | right-swap | left |

### tc-bf, tc_d1000_parsize50000_nocyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.10 | 0.07 | 2.58 | 1.09 | 2.65 | 0.21 | 0.02 | 0.01 | 2.27 | 0.60 | 0.73 | 17.70 |
| median | 1.76 | 1.29 | 2.76 | 3.44 | 11.69 | 1.18 | 1.12 | 1.03 | 4.52 | 0.93 | 6.93 | 19.66 |
| worst | 11.75 | 8.10 | 19.92 | 12.67 | 29.33 | 10.03 | 19.02 | 16.14 | 23.22 | 6.95 | - | - |
| | left | left | right | left | left | left | left | left | left | right | left | left |

### tc-fb, tc_d1000_parsize50000_nocyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.10 | 0.07 | 2.60 | 1.09 | 2.66 | 0.20 | 0.02 | 0.01 | 2.31 | 0.60 | 0.64 | 17.79 |
| median | 0.11 | 0.09 | 2.67 | 2.41 | 11.79 | 0.21 | 0.02 | 0.02 | 4.42 | 0.96 | 0.98 | 19.25 |
| worst | 5.97 | 7.24 | 20.32 | 13.01 | 27.44 | 8.36 | 9.02 | 5.96 | 23.62 | 6.71 | - | - |
| | left-swap | left-swap | left | right-swap | right-swap | double-swap | left-swap | double-swap | left-swap | right | double-swap | left |

### sg-ff, sg_d500_parsize5000_sibsize1000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.19 | 0.81 | 2.60 | 1.05 | 1.70 | 1.05 | 1.55 | 1.32 | 6.75 | 0.34 | 5.97 | 38.23 |
| median | 1.37 | 1.15 | 2.64 | 1.47 | 8.26 | 1.64 | 1.87 | 1.52 | 12.09 | 0.42 | 6.31 | 38.47 |
| worst | 1.50 | 1.18 | 2.64 | 1.52 | 8.58 | 1.80 | 2.26 | 2.05 | 12.16 | 0.45 | 6.58 | 38.71 |
| | x-sg-y | x-sg-y | x-sg-y | sg-y-x | sg-y-x | sg-x-y | x-sg-y | sg-y-x | y-sg-x | sg-x-y | sg-x-y | y-sg-x |

### sg-bf, sg_d500_parsize5000_sibsize1000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.04 | 0.68 | 2.59 | 1.10 | 4.47 | 0.69 | 1.19 | 0.96 | 6.74 | 0.33 | 2.55 | 37.17 |
| median | 1.42 | 0.89 | 2.61 | 1.32 | 6.50 | 1.06 | 1.78 | 1.43 | 12.19 | 0.42 | 6.06 | 37.55 |
| worst | 1.66 | 1.01 | 2.61 | 1.40 | 6.78 | 1.09 | 1.79 | 1.53 | 12.22 | 0.44 | 6.52 | 37.65 |
| | x-sg-y | x-sg-y | sg-x-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | y-sg-x | sg-x-y | x-sg-y | sg-x-y |

### sg-fb, sg_d500_parsize5000_sibsize1000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.04 | 0.68 | 2.60 | 1.10 | 4.53 | 0.68 | 1.24 | 0.97 | 6.72 | 0.38 | 2.16 | 37.27 |
| median | 1.40 | 0.95 | 2.62 | 1.29 | 6.23 | 1.06 | 1.70 | 1.48 | 12.35 | 0.42 | 6.21 | 37.41 |
| worst | 1.66 | 0.95 | 2.65 | 1.36 | 6.95 | 1.12 | 1.78 | 1.54 | 12.46 | 0.44 | 6.69 | 37.46 |
| | y-sg-x | y-sg-x | x-sg-y | y-sg-x | y-sg-x | y-sg-x | x-sg-y | x-sg-y | y-sg-x | x-sg-y | y-sg-x | sg-y-x |

### sg-ff, sg_d500_parsize5000_sibsize1000_nocyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.77 | 0.55 | 1.45 | 0.60 | 1.19 | 0.67 | 0.81 | 0.66 | 3.60 | 0.30 | 3.66 | 13.09 |
| median | 1.03 | 0.68 | 1.50 | 0.72 | 5.09 | 0.98 | 0.94 | 0.80 | 5.23 | 0.34 | 4.91 | 13.20 |
| worst | 1.18 | 0.74 | 1.50 | 0.74 | 5.49 | 1.03 | 1.21 | 1.11 | 5.48 | 0.35 | 4.93 | 13.39 |
| | x-sg-y | x-sg-y | y-sg-x | y-sg-x | sg-x-y | sg-x-y | x-sg-y | sg-y-x | y-sg-x | sg-x-y | sg-x-y | x-sg-y |

### sg-bf, sg_d500_parsize5000_sibsize1000_nocyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.49 | 0.30 | 1.46 | 0.29 | 2.42 | 0.30 | 0.51 | 0.41 | 3.70 | 0.29 | 1.66 | 12.45 |
| median | 0.99 | 0.60 | 1.48 | 0.94 | 4.24 | 0.68 | 0.83 | 0.69 | 5.26 | 0.34 | 3.69 | 12.64 |
| worst | 1.35 | 0.75 | 1.49 | 1.05 | 5.12 | 0.76 | 0.95 | 0.76 | 5.26 | 0.36 | 4.10 | 12.85 |
| | x-sg-y | x-sg-y | sg-y-x | x-sg-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | y-sg-x | sg-x-y | x-sg-y | sg-x-y |

### sg-fb, sg_d500_parsize5000_sibsize1000_nocyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.49 | 0.30 | 1.46 | 0.27 | 2.56 | 0.29 | 0.50 | 0.38 | 3.56 | 0.30 | 1.59 | 12.26 |
| median | 1.03 | 0.67 | 1.51 | 0.94 | 4.16 | 0.71 | 0.83 | 0.67 | 5.34 | 0.33 | 3.90 | 12.60 |
| worst | 1.20 | 0.70 | 1.52 | 1.12 | 4.99 | 0.83 | 0.94 | 0.81 | 5.42 | 0.36 | 3.98 | 12.93 |
| | y-sg-x | y-sg-x | x-sg-y | y-sg-x | y-sg-x | y-sg-x | y-sg-x | y-sg-x | y-sg-x | sg-x-y | y-sg-x | sg-y-x |

### a-ff, d1000_relsize10000_cyc (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 2.74 | 1.29 | 7.61 | 2.63 | 6.73 | 3.17 | 3.08 | 2.82 | 9.62 | 1.88 | - | - |
| median | 4.68 | 4.71 | 18.89 | 5.92 | 15.38 | 6.29 | 5.42 | 5.19 | 24.64 | 2.74 | - | - |
| worst | 23.65 | 10.14 | 22.88 | 9.93 | 32.41 | 9.02 | 5.64 | 5.45 | 25.54 | 2.85 | - | - |
| | ababbaab | abababab | baababab | abababab | abababab | abababab | abababab | abababba | babaabba | abababab |  |  |

### a-bf, d1000_relsize10000_cyc (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.08 | 0.08 | 7.66 | 0.74 | 2.66 | 0.20 | 0.03 | 0.02 | 9.48 | 1.91 | 0.63 | - |
| median | 0.09 | 0.09 | 19.00 | 0.89 | 2.77 | 0.22 | 0.03 | 0.02 | 24.64 | 2.73 | 1.16 | - |
| worst | 0.90 | 0.34 | 22.95 | 1.06 | 3.06 | 0.35 | 0.10 | 0.05 | 25.42 | 2.88 | 2.05 | - |
| | abababab | ababbaab | abbaabab | baabbaba | abbabaab | abababab | abbaabab | ababbaab | baababba | abbaabab | abababab |  |

### a-fb, d1000_relsize10000_cyc (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.08 | 0.08 | 7.60 | 0.86 | 2.78 | 0.21 | 0.03 | 0.02 | 9.70 | 1.87 | 0.67 | - |
| median | 1.12 | 0.31 | 19.17 | 0.99 | 3.37 | 0.39 | 0.22 | 0.20 | 24.58 | 2.77 | 2.34 | - |
| worst | 1.97 | 0.74 | 22.58 | 1.24 | 4.28 | 0.62 | 0.46 | 0.41 | 26.11 | 2.90 | 3.48 | - |
| | babababa | babababa | babaabab | bababaab | babababa | babababa | bababaab | bababaab | bababaab | abababab | babababa |  |

### b1-ff, d1000_relsize10000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.19 | 0.15 | 0.44 | 0.40 | 1.78 | 0.21 | 0.12 | 0.10 | 0.46 | 0.09 | 2.02 | 5.87 |
| median | 0.25 | 0.22 | 0.49 | 0.41 | 1.84 | 0.22 | 0.15 | 0.13 | 0.48 | 0.10 | 2.16 | 5.98 |
| worst | 1.95 | 0.63 | 0.50 | 0.72 | 3.13 | 0.51 | 0.16 | 0.14 | 0.49 | 0.10 | 3.75 | 6.05 |
| | abab | abba | abab | abab | abab | abab | abba | abab | baab | abab | abba | baba |

### b1-bf, d1000_relsize10000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.07 | 0.07 | 0.44 | 0.34 | 1.66 | 0.12 | 0.01 | 0.01 | 0.35 | 0.08 | 0.42 | 3.75 |
| median | 0.07 | 0.07 | 0.49 | 0.35 | 1.68 | 0.12 | 0.01 | 0.01 | 0.36 | 0.09 | 0.52 | 3.87 |
| worst | 0.07 | 0.07 | 0.50 | 0.42 | 1.74 | 0.13 | 0.01 | 0.01 | 0.38 | 0.09 | 0.53 | 3.90 |
| | baab | abab | baab | abba | abab | abab | baab | abba | abba | abab | abab | abab |

### b1-fb, d1000_relsize10000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.07 | 0.07 | 0.43 | 0.35 | 1.64 | 0.12 | 0.01 | 0.01 | 0.35 | 0.08 | 0.38 | 3.76 |
| median | 0.10 | 0.08 | 0.49 | 0.36 | 1.70 | 0.13 | 0.02 | 0.02 | 0.36 | 0.08 | 0.58 | 3.81 |
| worst | 0.10 | 0.09 | 0.50 | 0.41 | 1.71 | 0.13 | 0.03 | 0.02 | 0.36 | 0.08 | 0.61 | 3.83 |
| | baba | baba | abab | baab | baab | baab | baba | baba | baab | abba | baba | baab |

### b2-ff, d1000_relsize10000_cyc (2 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.08 | 0.08 | 0.07 | 0.19 | 1.14 | 0.09 | 0.02 | 0.01 | 0.06 | 0.01 | 0.58 | 1.77 |
| median | 0.09 | 0.08 | 0.07 | 0.20 | 1.15 | 0.09 | 0.02 | 0.02 | 0.06 | 0.02 | 0.61 | 1.81 |
| worst | 0.09 | 0.08 | 0.07 | 0.20 | 1.15 | 0.09 | 0.02 | 0.02 | 0.06 | 0.02 | 0.61 | 1.81 |
| | ab | ba | ab | ab | ab | ba | ab | ab | ba | ba | ba | ab |

### b2-bf, d1000_relsize10000_cyc (2 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.07 | 0.07 | 0.07 | 0.19 | 1.09 | 0.08 | 0.01 | 0.01 | 0.04 | 0.01 | 0.35 | 1.46 |
| median | 0.07 | 0.07 | 0.07 | 0.24 | 1.16 | 0.08 | 0.01 | 0.01 | 0.04 | 0.01 | 0.40 | 1.50 |
| worst | 0.07 | 0.07 | 0.07 | 0.24 | 1.16 | 0.08 | 0.01 | 0.01 | 0.04 | 0.01 | 0.40 | 1.50 |
| | ab | ab | ba | ba | ab | ab | ab | ab | ab | ab | ab | ab |

### b2-fb, d1000_relsize10000_cyc (2 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.07 | 0.07 | 0.07 | 0.19 | 1.10 | 0.08 | 0.01 | 0.01 | 0.04 | 0.01 | 0.37 | 1.52 |
| median | 0.07 | 0.07 | 0.07 | 0.24 | 1.10 | 0.08 | 0.01 | 0.01 | 0.04 | 0.01 | 0.37 | 1.85 |
| worst | 0.07 | 0.07 | 0.07 | 0.24 | 1.10 | 0.08 | 0.01 | 0.01 | 0.04 | 0.01 | 0.37 | 1.85 |
| | ba | ba | ab | ab | ab | ba | ab | ba | ab | ab | ab | ab |

## Effect of running several jobs at a time

Median time relative to one job at a time (geometric mean over the sample) and, between brackets, the median spread (max/min - 1) of the repeats.

| engine | 1 jobs | 2 jobs | 4 jobs | 8 jobs | 12 jobs |
|---|---:|---:|---:|---:|---:|
| xsb | 1.00 (1%) | 1.03 (6%) | 1.23 (23%) | 1.81 (8%) | 2.12 (10%) |
| swi | 1.00 (2%) | 0.99 (3%) | 1.11 (8%) | 1.73 (27%) | 1.95 (15%) |
| clingo | 1.00 (2%) | 1.02 (1%) | 1.15 (14%) | 1.49 (45%) | 1.76 (8%) |
| picat | 1.00 (2%) | 1.02 (5%) | 1.14 (4%) | 1.35 (8%) | 1.44 (7%) |
| ciao | 1.00 (1%) | 0.98 (4%) | 1.05 (7%) | 1.22 (8%) | 1.36 (15%) |
| yap | 1.00 (1%) | 1.01 (3%) | 1.07 (7%) | 1.56 (34%) | 1.54 (28%) |
| souffle | 1.00 (1%) | 1.00 (5%) | 1.00 (3%) | 1.17 (9%) | 1.27 (7%) |
| souffle-c | 1.00 (1%) | 0.99 (5%) | 1.04 (6%) | 1.19 (12%) | 1.35 (6%) |
| nemo | 1.00 (1%) | 1.00 (4%) | 1.04 (2%) | 1.21 (6%) | 1.32 (12%) |
| flowlog | 1.00 (0%) | 0.98 (4%) | 1.02 (6%) | 1.16 (6%) | 1.22 (8%) |
| jena | 1.00 (3%) | 1.04 (7%) | 1.15 (8%) | 1.48 (17%) | 1.58 (10%) |
| drools | 1.00 (1%) | 0.99 (3%) | 1.05 (4%) | 1.26 (10%) | 1.35 (10%) |

