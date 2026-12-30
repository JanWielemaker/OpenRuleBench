# All formulations of the same rules

126 formulations, limits: 60 seconds and 6 GB, 8 jobs at a time.

Time is the CPU time of the process. Mean is the weighted geometric mean, where a failure counts as 10 (or 2) times the limit.

| engine | completed | timeout | error | wrong | n/a | mean (x10) | mean (x2) |
|---|---:|---:|---:|---:|---:|---:|---:|
| souffle-c | 98% | 2 | 0 | 0 | 0 | 0.65 | 0.63 |
| flowlog | 100% | 0 | 0 | 0 | 0 | 0.73 | 0.73 |
| souffle | 98% | 2 | 0 | 0 | 0 | 0.75 | 0.73 |
| swi | 98% | 2 | 0 | 0 | 0 | 0.87 | 0.85 |
| xsb | 98% | 2 | 0 | 0 | 0 | 1.11 | 1.08 |
| yap | 92% | 9 | 0 | 0 | 0 | 1.35 | 1.18 |
| picat | 96% | 4 | 0 | 0 | 0 | 1.91 | 1.80 |
| clingo | 94% | 6 | 0 | 0 | 0 | 4.81 | 4.40 |
| nemo | 94% | 0 | 6 | 0 | 0 | 5.64 | 5.16 |
| ciao | 94% | 6 | 0 | 0 | 0 | 6.62 | 6.05 |
| jena | 85% | 28 | 0 | 0 | 0 | 6.68 | 5.27 |
| drools | 67% | 57 | 15 | 0 | 0 | 49.42 | 28.90 |

## Performance profile

Percentage (weighted) solved within a factor of the fastest engine for the same formulation. Times below 0.1 s count as that.

| engine | 1x | 1.5x | 2x | 5x | 10x | 20x | 50x | 100x | 1000x |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| xsb | 21 | 32 | 39 | 77 | 96 | 97 | 98 | 98 | 98 |
| swi | 28 | 44 | 54 | 86 | 98 | 98 | 98 | 98 | 98 |
| clingo | 11 | 11 | 11 | 16 | 44 | 78 | 80 | 86 | 94 |
| picat | 3 | 8 | 8 | 63 | 83 | 93 | 96 | 96 | 96 |
| ciao | 0 | 0 | 0 | 3 | 23 | 66 | 91 | 91 | 94 |
| yap | 11 | 24 | 31 | 81 | 91 | 92 | 92 | 92 | 92 |
| souffle | 31 | 47 | 64 | 95 | 98 | 98 | 98 | 98 | 98 |
| souffle-c | 47 | 63 | 69 | 98 | 98 | 98 | 98 | 98 | 98 |
| nemo | 11 | 11 | 11 | 27 | 38 | 56 | 82 | 86 | 94 |
| flowlog | 66 | 75 | 81 | 84 | 88 | 92 | 99 | 100 | 100 |
| jena | 0 | 0 | 0 | 10 | 39 | 67 | 85 | 85 | 85 |
| drools | 0 | 0 | 0 | 0 | 0 | 4 | 33 | 45 | 67 |

## Effect of the formulation

Best / median / worst time in seconds, `-` is a failure. The last line is the best formulation.

### tc-ff, tc_d1000_parsize50000_cyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 4.33 | 3.16 | 11.27 | 7.41 | 10.62 | 4.02 | 1.65 | 1.00 | 9.64 | 1.81 | 49.01 | - |
| median | 14.15 | 9.55 | 13.00 | 9.23 | 18.28 | - | 6.36 | 6.52 | 32.82 | 3.39 | - | - |
| worst | - | - | - | - | - | - | 53.73 | 30.72 | - | 53.12 | - | - |
| | left | left | right | left | right-swap | left | right | right | left | right | right-swap |  |

### tc-bf, tc_d1000_parsize50000_cyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.10 | 0.07 | 12.13 | 1.18 | 2.90 | 0.20 | 0.03 | 0.02 | 9.39 | 1.93 | 0.85 | - |
| median | 7.85 | 10.74 | 13.13 | 9.38 | 45.02 | - | 4.67 | 4.26 | 31.45 | 3.43 | 40.95 | - |
| worst | - | - | - | - | - | - | - | - | - | 57.39 | - | - |
| | left-swap | left | left | left | left | left | left | left | left | right | left |  |

### tc-fb, tc_d1000_parsize50000_cyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.09 | 0.08 | 11.07 | 1.13 | 3.51 | 0.22 | 0.02 | 0.02 | 9.47 | 1.90 | 0.94 | - |
| median | 5.25 | 3.26 | 12.31 | 9.73 | 42.20 | - | 2.36 | 2.61 | 32.29 | 3.41 | 52.05 | - |
| worst | 56.35 | 53.88 | - | - | - | - | - | - | - | 53.33 | - | - |
| | right-swap | right-swap | left-swap | right-swap | right-swap | right-swap | right-swap | right-swap | left | right | right-swap |  |

### tc-ff, tc_d1000_parsize50000_nocyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 2.59 | 2.23 | 4.42 | 3.15 | 6.24 | 2.27 | 0.59 | 0.41 | 2.81 | 0.66 | 12.15 | 28.25 |
| median | 9.69 | 3.76 | 6.04 | 3.98 | 9.67 | 3.91 | 1.52 | 1.35 | 6.45 | 1.07 | 19.83 | 32.45 |
| worst | 27.33 | 18.31 | 40.64 | 16.26 | 25.44 | 18.19 | 5.67 | 3.08 | 26.72 | 7.46 | - | - |
| | left | left | right | left-swap | right | left | right | right | left | right | right-swap | right |

### tc-bf, tc_d1000_parsize50000_nocyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.11 | 0.08 | 4.34 | 1.37 | 3.12 | 0.21 | 0.02 | 0.01 | 2.65 | 0.66 | 0.94 | 22.37 |
| median | 3.74 | 2.71 | 5.70 | 5.70 | 12.15 | 2.44 | 1.24 | 1.26 | 6.30 | 1.07 | 9.48 | 28.97 |
| worst | 27.42 | 18.73 | 40.28 | 16.40 | 36.94 | 24.89 | 22.03 | 18.45 | 25.88 | 7.79 | - | - |
| | left-swap | left | right | left | left | left-swap | left | left | left-swap | right | left | right-swap |

### tc-fb, tc_d1000_parsize50000_nocyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.11 | 0.07 | 4.83 | 1.29 | 2.96 | 0.20 | 0.02 | 0.01 | 2.72 | 0.64 | 0.76 | 24.13 |
| median | 0.12 | 0.11 | 5.86 | 2.81 | 13.04 | 0.24 | 0.03 | 0.02 | 6.40 | 1.06 | 1.34 | 28.46 |
| worst | 9.81 | 18.40 | 39.77 | 16.98 | 30.04 | 20.67 | 11.02 | 6.30 | 25.84 | 7.12 | - | - |
| | double-swap | left-swap | left | double-swap | left-swap | left-swap | right-swap | left-swap | left-swap | right | left-swap | left |

### sg-ff, sg_d500_parsize5000_sibsize1000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.52 | 1.29 | 6.14 | 1.88 | 3.51 | 1.86 | 1.66 | 1.44 | 8.35 | 0.37 | 8.20 | 51.01 |
| median | 3.19 | 2.00 | 7.36 | 2.88 | 9.55 | 2.17 | 2.05 | 1.68 | 17.10 | 0.47 | 12.48 | 54.19 |
| worst | 3.29 | 2.71 | 7.41 | 3.13 | 9.95 | 2.86 | 2.57 | 2.48 | 18.59 | 0.53 | 15.29 | 55.79 |
| | x-sg-y | x-sg-y | sg-y-x | y-sg-x | sg-y-x | sg-y-x | x-sg-y | x-sg-y | y-sg-x | sg-x-y | y-sg-x | x-sg-y |

### sg-bf, sg_d500_parsize5000_sibsize1000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.24 | 0.85 | 5.69 | 1.26 | 4.89 | 0.86 | 1.33 | 1.09 | 8.28 | 0.38 | 3.00 | 49.01 |
| median | 2.84 | 2.13 | 6.65 | 3.29 | 9.32 | 1.85 | 1.97 | 1.70 | 16.15 | 0.46 | 10.57 | 50.79 |
| worst | 3.33 | 2.71 | 6.88 | 3.46 | 10.20 | 2.46 | 2.02 | 1.71 | 16.55 | 0.47 | 18.39 | 53.09 |
| | x-sg-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | y-sg-x | y-sg-x | y-sg-x | sg-x-y | x-sg-y | sg-y-x |

### sg-fb, sg_d500_parsize5000_sibsize1000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.20 | 0.89 | 5.63 | 1.25 | 4.91 | 0.86 | 1.30 | 1.05 | 8.38 | 0.41 | 2.77 | 46.95 |
| median | 1.99 | 2.38 | 6.81 | 2.11 | 9.73 | 1.27 | 1.89 | 1.56 | 16.25 | 0.45 | 12.07 | 50.94 |
| worst | 2.58 | 2.67 | 6.96 | 2.49 | 10.70 | 2.80 | 1.94 | 1.77 | 17.35 | 0.51 | 16.65 | 51.00 |
| | y-sg-x | y-sg-x | sg-x-y | y-sg-x | y-sg-x | y-sg-x | y-sg-x | x-sg-y | y-sg-x | sg-x-y | y-sg-x | x-sg-y |

### sg-ff, sg_d500_parsize5000_sibsize1000_nocyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.11 | 1.20 | 3.05 | 0.79 | 2.02 | 1.14 | 0.91 | 0.73 | 4.98 | 0.32 | 4.96 | 16.83 |
| median | 2.08 | 1.66 | 3.64 | 1.10 | 5.72 | 1.35 | 1.04 | 0.80 | 7.67 | 0.38 | 6.83 | 17.77 |
| worst | 2.35 | 1.90 | 4.01 | 1.38 | 6.24 | 1.54 | 1.36 | 1.15 | 8.11 | 0.38 | 8.55 | 18.63 |
| | x-sg-y | x-sg-y | y-sg-x | x-sg-y | sg-x-y | sg-x-y | x-sg-y | sg-y-x | y-sg-x | sg-x-y | sg-y-x | sg-x-y |

### sg-bf, sg_d500_parsize5000_sibsize1000_nocyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.62 | 0.33 | 3.70 | 0.31 | 2.90 | 0.36 | 0.55 | 0.42 | 4.76 | 0.33 | 2.12 | 15.58 |
| median | 1.30 | 1.06 | 3.97 | 1.60 | 5.60 | 1.08 | 0.95 | 0.71 | 7.17 | 0.37 | 5.04 | 16.77 |
| worst | 1.83 | 1.08 | 4.12 | 1.76 | 7.29 | 1.61 | 1.06 | 0.83 | 7.83 | 0.41 | 5.39 | 17.01 |
| | x-sg-y | x-sg-y | sg-x-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | sg-x-y | sg-x-y | x-sg-y | sg-y-x |

### sg-fb, sg_d500_parsize5000_sibsize1000_nocyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.57 | 0.34 | 2.94 | 0.34 | 2.70 | 0.37 | 0.57 | 0.40 | 4.66 | 0.32 | 1.89 | 16.16 |
| median | 2.11 | 1.40 | 3.55 | 1.37 | 5.71 | 1.29 | 0.92 | 0.76 | 7.38 | 0.36 | 5.09 | 17.18 |
| worst | 2.21 | 1.43 | 3.77 | 1.43 | 7.04 | 1.34 | 1.07 | 0.86 | 7.80 | 0.38 | 5.48 | 17.25 |
| | y-sg-x | y-sg-x | x-sg-y | y-sg-x | y-sg-x | y-sg-x | y-sg-x | y-sg-x | y-sg-x | sg-x-y | y-sg-x | sg-x-y |

### a-ff, d1000_relsize10000_cyc (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 3.20 | 1.39 | 8.92 | 3.33 | 7.36 | 7.06 | 3.31 | 3.04 | 10.89 | 2.06 | - | - |
| median | 9.65 | 16.34 | 25.23 | 8.20 | 24.62 | 12.97 | 7.36 | 8.21 | 34.20 | 3.09 | - | - |
| worst | 44.58 | 22.46 | 31.33 | 15.05 | 49.30 | 19.14 | 10.47 | 10.43 | 40.44 | 3.34 | - | - |
| | abababab | abababab | abbaabab | abababab | abababab | babababa | abababba | abababba | baababba | abababab |  |  |

### a-bf, d1000_relsize10000_cyc (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.09 | 0.08 | 8.79 | 0.89 | 2.86 | 0.21 | 0.03 | 0.02 | 10.85 | 2.11 | 0.81 | - |
| median | 0.11 | 0.10 | 26.55 | 1.04 | 3.12 | 0.23 | 0.04 | 0.03 | 30.12 | 3.08 | 1.57 | - |
| worst | 0.96 | 0.36 | 31.89 | 1.28 | 3.40 | 0.47 | 0.11 | 0.06 | 40.55 | 3.36 | 2.27 | - |
| | abbabaab | abbabaab | abbaabab | baabbaab | baababba | bababaab | abbaabab | abababab | baabbaba | abbaabab | abababab |  |

### a-fb, d1000_relsize10000_cyc (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.09 | 0.09 | 9.30 | 1.06 | 2.96 | 0.21 | 0.03 | 0.02 | 10.73 | 2.10 | 0.78 | - |
| median | 1.22 | 0.38 | 24.82 | 1.24 | 3.65 | 0.57 | 0.25 | 0.22 | 33.88 | 3.07 | 2.86 | - |
| worst | 3.27 | 0.87 | 31.52 | 1.50 | 5.16 | 1.35 | 0.49 | 0.46 | 41.23 | 3.43 | 4.80 | - |
| | babababa | babababa | abbaabab | bababaab | bababaab | babababa | bababaab | bababaab | babaabab | ababbaba | babababa |  |

### b1-ff, d1000_relsize10000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.20 | 0.16 | 0.64 | 0.49 | 2.02 | 0.26 | 0.13 | 0.11 | 0.55 | 0.10 | 3.23 | 7.16 |
| median | 0.42 | 0.41 | 0.88 | 0.55 | 2.13 | 0.41 | 0.17 | 0.15 | 0.58 | 0.10 | 3.41 | 8.00 |
| worst | 2.47 | 0.92 | 0.90 | 0.85 | 3.38 | 0.75 | 0.19 | 0.16 | 0.59 | 0.12 | 5.25 | 8.01 |
| | abab | abba | baab | abab | abba | abba | abba | abab | abab | abab | baba | baba |

### b1-bf, d1000_relsize10000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.08 | 0.08 | 0.65 | 0.43 | 1.75 | 0.12 | 0.02 | 0.01 | 0.39 | 0.09 | 0.48 | 4.58 |
| median | 0.09 | 0.08 | 0.81 | 0.44 | 1.90 | 0.14 | 0.02 | 0.01 | 0.43 | 0.09 | 0.62 | 4.71 |
| worst | 0.09 | 0.08 | 0.84 | 0.55 | 1.98 | 0.14 | 0.02 | 0.01 | 0.44 | 0.09 | 0.69 | 4.77 |
| | baab | abab | abab | abba | abab | abba | abab | abab | abab | baba | abab | abab |

### b1-fb, d1000_relsize10000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.09 | 0.08 | 0.65 | 0.42 | 1.87 | 0.13 | 0.02 | 0.01 | 0.41 | 0.09 | 0.50 | 4.54 |
| median | 0.11 | 0.09 | 0.77 | 0.44 | 1.94 | 0.14 | 0.03 | 0.02 | 0.44 | 0.09 | 0.94 | 4.74 |
| worst | 0.12 | 0.10 | 0.89 | 0.51 | 1.95 | 0.14 | 0.03 | 0.02 | 0.45 | 0.09 | 0.96 | 5.00 |
| | baba | baab | abab | abba | abba | baab | baba | baba | abab | abab | baba | baab |

### b2-ff, d1000_relsize10000_cyc (2 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.09 | 0.09 | 0.07 | 0.22 | 1.26 | 0.10 | 0.03 | 0.02 | 0.07 | 0.01 | 0.99 | 2.37 |
| median | 0.09 | 0.09 | 0.08 | 0.24 | 1.27 | 0.10 | 0.03 | 0.02 | 0.07 | 0.01 | 1.01 | 2.46 |
| worst | 0.09 | 0.09 | 0.08 | 0.24 | 1.27 | 0.10 | 0.03 | 0.02 | 0.07 | 0.01 | 1.01 | 2.46 |
| | ba | ab | ba | ab | ab | ab | ab | ab | ba | ab | ab | ab |

### b2-bf, d1000_relsize10000_cyc (2 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.09 | 0.08 | 0.07 | 0.23 | 1.19 | 0.10 | 0.01 | 0.01 | 0.05 | 0.01 | 0.47 | 1.92 |
| median | 0.09 | 0.08 | 0.08 | 0.29 | 1.24 | 0.10 | 0.01 | 0.01 | 0.05 | 0.01 | 0.54 | 2.09 |
| worst | 0.09 | 0.08 | 0.08 | 0.29 | 1.24 | 0.10 | 0.01 | 0.01 | 0.05 | 0.01 | 0.54 | 2.09 |
| | ba | ab | ba | ba | ab | ba | ab | ba | ab | ab | ab | ab |

### b2-fb, d1000_relsize10000_cyc (2 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.09 | 0.08 | 0.08 | 0.21 | 1.27 | 0.09 | 0.01 | 0.01 | 0.05 | 0.01 | 0.41 | 1.85 |
| median | 0.09 | 0.08 | 0.08 | 0.35 | 1.30 | 0.10 | 0.01 | 0.01 | 0.05 | 0.01 | 0.48 | 2.01 |
| worst | 0.09 | 0.08 | 0.08 | 0.35 | 1.30 | 0.10 | 0.01 | 0.01 | 0.05 | 0.01 | 0.48 | 2.01 |
| | ba | ab | ab | ab | ba | ba | ba | ab | ab | ab | ba | ba |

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

