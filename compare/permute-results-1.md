# All formulations of the same rules

142 formulations, limits: 60 seconds and 6 GB, 8 jobs at a time.

Time is the CPU time of the process. Mean is the weighted geometric mean, where a failure counts as 10 (or 2) times the limit.

| engine | completed | timeout | error | wrong | n/a | mean (x10) | mean (x2) |
|---|---:|---:|---:|---:|---:|---:|---:|
| souffle-c | 97% | 9 | 0 | 0 | 0 | 1.37 | 1.31 |
| souffle | 96% | 10 | 0 | 0 | 0 | 1.60 | 1.51 |
| flowlog | 99% | 1 | 0 | 0 | 0 | 2.86 | 2.81 |
| swi | 94% | 12 | 0 | 0 | 0 | 2.93 | 2.68 |
| yap | 85% | 26 | 4 | 0 | 0 | 5.39 | 4.26 |
| xsb | 88% | 26 | 0 | 0 | 0 | 6.44 | 5.35 |
| picat | 93% | 18 | 0 | 0 | 0 | 7.30 | 6.53 |
| nemo | 78% | 6 | 54 | 0 | 0 | 22.61 | 15.81 |
| jena | 72% | 50 | 0 | 0 | 0 | 26.16 | 16.79 |
| clingo | 74% | 64 | 0 | 0 | 0 | 28.91 | 19.05 |
| ciao | 74% | 45 | 0 | 0 | 0 | 30.26 | 20.01 |
| drools | 28% | 80 | 28 | 0 | 0 | 206.84 | 64.69 |

## Performance profile

Percentage (weighted) solved within a factor of the fastest engine for the same formulation. Times below 0.1 s count as that.

| engine | 1x | 1.5x | 2x | 5x | 10x | 20x | 50x | 100x | 1000x |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| xsb | 2 | 9 | 15 | 47 | 72 | 77 | 81 | 86 | 88 |
| swi | 7 | 20 | 28 | 80 | 94 | 94 | 94 | 94 | 94 |
| clingo | 0 | 0 | 0 | 6 | 31 | 53 | 59 | 60 | 74 |
| picat | 2 | 14 | 20 | 42 | 60 | 72 | 84 | 91 | 93 |
| ciao | 0 | 0 | 0 | 3 | 19 | 45 | 53 | 68 | 74 |
| yap | 6 | 14 | 19 | 49 | 75 | 84 | 85 | 85 | 85 |
| souffle | 25 | 53 | 74 | 96 | 96 | 96 | 96 | 96 | 96 |
| souffle-c | 46 | 71 | 82 | 97 | 97 | 97 | 97 | 97 | 97 |
| nemo | 0 | 0 | 0 | 7 | 38 | 58 | 65 | 68 | 78 |
| flowlog | 40 | 56 | 65 | 75 | 79 | 83 | 90 | 95 | 99 |
| jena | 0 | 0 | 0 | 6 | 12 | 45 | 62 | 69 | 72 |
| drools | 0 | 0 | 0 | 0 | 0 | 0 | 14 | 23 | 28 |

## Effect of the formulation

Best / median / worst time in seconds, `-` is a failure. The last line is the best formulation.

### tc-ff, tc_d1000_parsize250000_cyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 39.31 | 15.56 | 49.55 | 28.84 | - | 25.62 | 7.87 | 4.29 | 45.53 | 8.33 | - | - |
| median | - | 40.02 | - | 48.22 | - | - | 36.40 | 25.69 | - | 17.32 | - | - |
| worst | - | - | - | - | - | - | 43.69 | 33.65 | - | 56.16 | - | - |
| | right | right | right | right-swap |  | left | right | right | left-swap | right |  |  |

### tc-bf, tc_d1000_parsize250000_cyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 5.66 | 0.40 | 49.22 | 5.92 | 15.40 | 1.12 | 0.07 | 0.06 | 53.06 | 9.59 | 11.26 | - |
| median | 41.92 | 34.67 | - | 35.08 | - | - | 26.30 | 25.58 | - | 15.80 | - | - |
| worst | - | - | - | - | - | - | - | - | - | 55.24 | - | - |
| | left | left-swap | left | left | left | left-swap | left | left | left-swap | right | left-swap |  |

### tc-fb, tc_d1000_parsize250000_cyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 5.41 | 0.24 | 47.39 | 5.29 | 16.74 | 1.31 | 0.08 | 0.06 | 45.54 | 8.25 | 11.81 | - |
| median | 49.64 | 19.80 | 53.85 | 34.70 | - | - | 9.03 | 17.47 | - | 18.63 | - | - |
| worst | - | - | - | - | - | - | - | 39.29 | - | - | - | - |
| | right | right-swap | left-swap | right-swap | right-swap | right | right-swap | right-swap | left | right | right |  |

### tc-ff, tc_d1000_parsize250000_nocyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 28.85 | 14.73 | 37.76 | 19.36 | 35.89 | 20.52 | 2.68 | 1.72 | 11.78 | 2.27 | 57.43 | - |
| median | 33.93 | 21.78 | 42.21 | 21.78 | 49.72 | 38.42 | 6.91 | 5.28 | 36.26 | 5.17 | - | - |
| worst | 53.92 | 33.51 | - | 45.28 | - | - | 9.65 | 7.53 | 52.42 | 9.58 | - | - |
| | right | left | left-swap | left-swap | left | left | left | right | left | right | right-swap |  |

### tc-bf, tc_d1000_parsize250000_nocyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 9.27 | 0.27 | 29.79 | 7.66 | 18.86 | 1.21 | 0.07 | 0.06 | 12.73 | 2.27 | 9.64 | - |
| median | 19.02 | 3.65 | 44.22 | 13.00 | - | 18.95 | 6.10 | 3.49 | 38.05 | 5.07 | 27.08 | - |
| worst | - | 29.84 | - | 48.39 | - | 57.47 | 31.67 | 22.04 | 53.91 | 9.83 | - | - |
| | left-swap | left | right | right | left | left | left | left | left | left | left |  |

### tc-fb, tc_d1000_parsize250000_nocyc (6 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 9.22 | 0.23 | 31.98 | 7.34 | 14.96 | 1.11 | 0.06 | 0.06 | 12.61 | 2.27 | 8.33 | - |
| median | 11.47 | 0.41 | 39.96 | 13.36 | - | 1.43 | 0.13 | 0.12 | 36.50 | 5.09 | 12.91 | - |
| worst | 41.54 | 27.71 | - | 54.68 | - | 54.43 | 13.05 | 10.15 | 54.76 | 10.32 | - | - |
| | right | left-swap | left | double-swap | double-swap | left-swap | double-swap | double-swap | left | right | right-swap |  |

### sg-ff, sg_d1000_parsize5000_sibsize1000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 2.58 | 2.31 | 11.81 | 2.83 | 8.93 | 2.94 | 2.39 | 2.13 | 11.18 | 1.16 | 20.23 | - |
| median | 9.21 | 6.52 | 13.35 | 6.79 | 13.19 | 5.30 | 2.62 | 3.21 | 17.48 | 1.26 | 46.78 | - |
| worst | 9.67 | 7.06 | 13.37 | 7.11 | 13.82 | 6.29 | 5.46 | 3.95 | 18.81 | 2.32 | 58.23 | - |
| | x-sg-y | x-sg-y | y-sg-x | x-sg-y | sg-y-x | x-sg-y | x-sg-y | x-sg-y | y-sg-x | sg-x-y | y-sg-x |  |

### sg-bf, sg_d1000_parsize5000_sibsize1000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.86 | 1.40 | 9.02 | 1.98 | 7.80 | 1.33 | 2.40 | 1.93 | 9.70 | 1.10 | 4.07 | - |
| median | 9.63 | 7.63 | 12.26 | 7.92 | 14.94 | 5.57 | 2.72 | 2.26 | 16.47 | 1.26 | 53.23 | - |
| worst | 10.22 | 7.81 | 12.58 | 10.87 | 19.31 | 6.23 | 2.86 | 2.77 | 17.02 | 1.35 | 54.01 | - |
| | x-sg-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | y-sg-x | y-sg-x | y-sg-x | sg-x-y | x-sg-y |  |

### sg-fb, sg_d1000_parsize5000_sibsize1000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.69 | 1.34 | 11.70 | 1.81 | 6.65 | 1.27 | 2.46 | 1.83 | 10.57 | 1.13 | 4.57 | - |
| median | 7.15 | 7.34 | 12.61 | 7.60 | 15.69 | 4.62 | 2.73 | 2.45 | 18.00 | 1.30 | 50.21 | - |
| worst | 7.54 | 8.57 | 12.90 | 8.26 | 23.31 | 6.59 | 3.39 | 2.74 | 19.03 | 1.68 | 55.45 | - |
| | y-sg-x | y-sg-x | y-sg-x | y-sg-x | y-sg-x | y-sg-x | sg-y-x | x-sg-y | y-sg-x | sg-y-x | y-sg-x |  |

### sg-ff, sg_d1000_parsize5000_sibsize1000_nocyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.21 | 1.07 | 2.92 | 0.75 | 1.83 | 0.93 | 0.73 | 0.66 | 2.05 | 0.58 | 6.18 | 15.05 |
| median | 2.08 | 1.89 | 2.99 | 1.81 | 4.14 | 1.03 | 0.83 | 0.80 | 3.23 | 0.60 | 9.11 | 16.05 |
| worst | 3.58 | 2.23 | 3.18 | 1.86 | 4.69 | 1.20 | 1.29 | 0.84 | 3.89 | 0.72 | 10.22 | 16.85 |
| | x-sg-y | sg-x-y | sg-x-y | y-sg-x | sg-x-y | x-sg-y | sg-y-x | sg-y-x | y-sg-x | sg-y-x | sg-y-x | sg-x-y |

### sg-bf, sg_d1000_parsize5000_sibsize1000_nocyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.10 | 0.09 | 2.63 | 0.14 | 1.78 | 0.07 | 0.08 | 0.06 | 2.62 | 0.55 | 1.36 | 13.49 |
| median | 2.01 | 2.09 | 3.10 | 2.08 | 5.64 | 1.27 | 0.71 | 0.55 | 3.01 | 0.61 | 7.22 | 13.67 |
| worst | 3.20 | 2.56 | 3.13 | 2.24 | 7.45 | 1.50 | 0.77 | 0.79 | 3.32 | 0.98 | 8.30 | 16.92 |
| | x-sg-y | x-sg-y | sg-x-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | x-sg-y | y-sg-x | x-sg-y | x-sg-y | y-sg-x |

### sg-fb, sg_d1000_parsize5000_sibsize1000_nocyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.12 | 0.10 | 2.91 | 0.15 | 1.44 | 0.06 | 0.07 | 0.06 | 2.40 | 0.57 | 1.47 | 12.60 |
| median | 2.04 | 1.28 | 3.22 | 1.98 | 6.81 | 1.19 | 0.68 | 0.56 | 3.61 | 0.65 | 6.73 | 13.74 |
| worst | 2.43 | 2.54 | 3.68 | 2.21 | 7.59 | 1.60 | 0.91 | 0.76 | 3.77 | 0.84 | 6.74 | 13.94 |
| | y-sg-x | y-sg-x | sg-y-x | y-sg-x | y-sg-x | y-sg-x | y-sg-x | y-sg-x | y-sg-x | sg-x-y | y-sg-x | sg-y-x |

### a-ff, d1000_relsize50000_cyc (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 45.57 | 21.92 | - | 25.05 | - | 48.28 | 41.56 | 34.61 | - | 23.50 | - | - |
| median | - | - | - | - | - | - | - | - | - | 41.25 | - | - |
| worst | - | - | - | - | - | - | - | - | - | 58.67 | - | - |
| | babababa | abababab |  | babababa |  | ababbaab | ababbaba | ababbaba |  | ababbaba |  |  |

### a-bf, d1000_relsize50000_cyc (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.43 | 0.36 | - | 4.95 | 15.09 | 1.10 | 0.28 | 0.24 | - | 23.24 | 2.99 | - |
| median | 1.04 | 1.02 | - | 6.01 | 20.73 | 2.03 | 0.58 | 0.36 | - | 41.62 | 9.74 | - |
| worst | 31.61 | 3.72 | - | 15.54 | 31.51 | 3.20 | 1.58 | 0.98 | - | 52.27 | 11.92 | - |
| | abbabaab | abbabaab |  | ababbaab | abbabaab | abbabaab | abbabaab | abbabaab |  | ababbaba | abababab |  |

### a-fb, d1000_relsize50000_cyc (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 3.10 | 1.21 | - | 6.24 | 22.71 | 5.18 | 2.24 | 2.00 | - | 24.07 | 5.37 | - |
| median | 41.66 | 6.66 | - | 15.89 | 57.19 | 16.05 | 8.63 | 8.30 | - | 42.50 | - | - |
| worst | - | 45.75 | - | - | - | - | 41.53 | 35.27 | - | 55.12 | - | - |
| | abababab | babababa |  | babababa | babababa | abababab | bababaab | babababa |  | abababba | bababaab |  |

### b1-ff, d1000_relsize50000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 2.77 | 3.46 | 20.34 | 5.80 | 15.66 | 6.06 | 2.60 | 2.41 | 9.80 | 1.55 | 58.66 | - |
| median | 5.67 | 10.35 | 28.13 | 11.16 | 27.90 | 15.52 | 7.02 | 6.83 | 11.17 | 2.27 | - | - |
| worst | 55.79 | 13.26 | 29.92 | 20.13 | - | 16.90 | 7.83 | 8.61 | 12.15 | 2.36 | - | - |
| | abba | abba | abab | abab | abab | abab | abab | abab | baba | abab | baba |  |

### b1-bf, d1000_relsize50000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.28 | 0.21 | 18.71 | 2.56 | 8.90 | 0.64 | 0.05 | 0.04 | 9.54 | 1.44 | 1.57 | - |
| median | 0.36 | 0.24 | 25.93 | 2.92 | 9.39 | 0.72 | 0.06 | 0.04 | 10.51 | 2.14 | 2.10 | - |
| worst | 0.41 | 0.28 | 25.97 | 3.26 | 11.42 | 0.82 | 0.06 | 0.04 | 12.24 | 2.44 | 2.16 | - |
| | abab | abab | abab | baba | abab | abab | abab | baba | baba | abba | baba |  |

### b1-fb, d1000_relsize50000_cyc (4 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.40 | 0.28 | 18.69 | 3.05 | 9.00 | 0.66 | 0.05 | 0.05 | 9.80 | 1.46 | 1.51 | - |
| median | 1.82 | 0.80 | 27.99 | 3.57 | 10.48 | 1.29 | 0.28 | 0.22 | 10.37 | 2.73 | 6.48 | - |
| worst | 2.00 | 1.07 | 30.39 | 3.68 | 15.11 | 1.74 | 0.41 | 0.44 | 10.58 | 3.14 | 7.29 | - |
| | baba | baba | baab | baab | baba | baab | baba | baba | abba | abba | baba |  |

### b2-ff, d1000_relsize50000_cyc (2 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.08 | 0.80 | 1.50 | 1.93 | 6.49 | 0.94 | 0.25 | 0.22 | 1.28 | 0.17 | 8.02 | 14.17 |
| median | 1.28 | 1.03 | 1.76 | 2.19 | 7.50 | 1.01 | 0.50 | 0.35 | 1.42 | 0.21 | 8.42 | 16.41 |
| worst | 1.28 | 1.03 | 1.76 | 2.19 | 7.50 | 1.01 | 0.50 | 0.35 | 1.42 | 0.21 | 8.42 | 16.41 |
| | ba | ab | ba | ba | ba | ab | ab | ab | ba | ab | ab | ab |

### b2-bf, d1000_relsize50000_cyc (2 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.30 | 0.22 | 1.47 | 2.12 | 5.87 | 0.43 | 0.03 | 0.02 | 1.04 | 0.18 | 1.13 | 9.15 |
| median | 0.31 | 0.23 | 2.81 | 2.40 | 6.82 | 0.50 | 0.04 | 0.03 | 1.44 | 0.27 | 1.32 | 10.41 |
| worst | 0.31 | 0.23 | 2.81 | 2.40 | 6.82 | 0.50 | 0.04 | 0.03 | 1.44 | 0.27 | 1.32 | 10.41 |
| | ba | ab | ab | ba | ab | ba | ab | ab | ab | ba | ab | ab |

### b2-fb, d1000_relsize50000_cyc (2 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.27 | 0.21 | 1.31 | 1.87 | 6.15 | 0.42 | 0.03 | 0.02 | 1.10 | 0.23 | 1.28 | 8.29 |
| median | 0.29 | 0.33 | 1.83 | 2.65 | 7.11 | 0.43 | 0.04 | 0.02 | 1.21 | 0.34 | 1.31 | 9.55 |
| worst | 0.29 | 0.33 | 1.83 | 2.65 | 7.11 | 0.43 | 0.04 | 0.02 | 1.21 | 0.34 | 1.31 | 9.55 |
| | ba | ba | ba | ab | ba | ba | ba | ba | ab | ab | ba | ab |

### negation, sg_d1000_parsize5000_sibsize1000 (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a |
| median | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a |
| worst | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a |
| |  |  |  |  |  |  |  |  |  |  |  |  |

