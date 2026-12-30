# All formulations of the same rules

72 formulations, limits: 120 seconds and 6 GB, 4 jobs at a time.

Time is the CPU time of the process. Mean is the weighted geometric mean, where a failure counts as 10 (or 2) times the limit.

| engine | completed | timeout | error | wrong | n/a | mean (x10) | mean (x2) |
|---|---:|---:|---:|---:|---:|---:|---:|
| flowlog | 100% | 0 | 0 | 0 | 0 | 0.52 | 0.52 |
| souffle-c | 100% | 0 | 0 | 0 | 0 | 0.77 | 0.77 |
| souffle | 100% | 0 | 0 | 0 | 0 | 0.92 | 0.92 |
| swi | 100% | 0 | 0 | 0 | 0 | 1.36 | 1.36 |
| xsb | 100% | 0 | 0 | 0 | 0 | 1.47 | 1.47 |
| nemo | 100% | 0 | 0 | 0 | 0 | 1.96 | 1.96 |
| clingo | 100% | 0 | 0 | 0 | 0 | 2.95 | 2.95 |
| drools | 100% | 0 | 0 | 0 | 0 | 14.50 | 14.50 |
| jena | 67% | 20 | 0 | 0 | 16 | 26.05 | 15.23 |
| picat | 75% | 24 | 0 | 0 | 0 | 27.76 | 18.57 |
| yap | 33% | 12 | 37 | 6 | 0 | 101.77 | 34.51 |
| ciao | 47% | 26 | 20 | 0 | 0 | 204.65 | 87.03 |

## Performance profile

Percentage (weighted) solved within a factor of the fastest engine for the same formulation. Times below 0.1 s count as that.

| engine | 1x | 1.5x | 2x | 5x | 10x | 20x | 50x | 100x | 1000x |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| xsb | 0 | 20 | 21 | 80 | 97 | 100 | 100 | 100 | 100 |
| swi | 0 | 21 | 26 | 78 | 100 | 100 | 100 | 100 | 100 |
| clingo | 0 | 0 | 9 | 48 | 64 | 96 | 100 | 100 | 100 |
| picat | 0 | 0 | 0 | 11 | 16 | 36 | 67 | 75 | 75 |
| ciao | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 18 | 47 |
| yap | 0 | 0 | 2 | 23 | 31 | 33 | 33 | 33 | 33 |
| souffle | 15 | 40 | 55 | 97 | 100 | 100 | 100 | 100 | 100 |
| souffle-c | 37 | 55 | 61 | 98 | 100 | 100 | 100 | 100 | 100 |
| nemo | 0 | 12 | 26 | 72 | 75 | 88 | 100 | 100 | 100 |
| flowlog | 80 | 94 | 98 | 100 | 100 | 100 | 100 | 100 | 100 |
| jena | 0 | 0 | 0 | 10 | 33 | 33 | 64 | 67 | 67 |
| drools | 0 | 0 | 0 | 0 | 7 | 27 | 75 | 86 | 100 |

## Effect of the formulation

Best / median / worst time in seconds, `-` is a failure. The last line is the best formulation.

### negation, sg_d500_parsize5000_sibsize1000 (16 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.49 | 1.18 | 5.20 | 1.82 | 64.03 | 1.33 | 1.70 | 1.38 | 7.77 | 0.55 | n/a | 58.11 |
| median | 1.84 | 1.82 | 8.15 | 5.86 | 99.11 | - | 2.40 | 1.83 | 13.00 | 0.64 | n/a | 66.27 |
| worst | 5.03 | 3.99 | 15.61 | 14.06 | - | - | 4.12 | 3.48 | 15.30 | 0.79 | n/a | 86.32 |
| | x-sg-y_left | sg-y-x_right-swap | sg-x-y_left-swap | sg-y-x_left-swap | sg-y-x_right | sg-y-x_left-swap | x-sg-y_right | x-sg-y_right | y-sg-x_right | sg-x-y_right |  | sg-y-x_right-swap |

### dblp, dblp (24 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 3.20 | 3.26 | 7.92 | - | - | - | 1.25 | 1.24 | 1.57 | 0.58 | 3.09 | 6.69 |
| median | 4.20 | 3.56 | 8.49 | - | - | - | 1.48 | 1.41 | 1.72 | 0.66 | 4.31 | 8.22 |
| worst | 6.77 | 5.41 | 14.36 | - | - | - | 1.83 | 2.53 | 3.55 | 1.26 | 6.23 | 10.11 |
| | mtya | myat | amyt |  |  |  | myat | maty | yamt | tmya | myat | mtay |

### mondial, mondial (12 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 0.26 | 0.12 | 0.33 | 4.13 | 8.70 | 0.34 | 0.06 | 0.05 | 0.14 | 0.04 | 2.19 | 1.90 |
| median | 0.29 | 0.13 | 0.38 | 4.44 | 9.62 | 0.40 | 0.09 | 0.07 | 0.15 | 0.04 | 3.43 | 2.25 |
| worst | 0.52 | 0.21 | 0.72 | 6.45 | 14.35 | 0.74 | 0.15 | 0.14 | 0.21 | 0.07 | 5.31 | 3.41 |
| | imn-pc | nim-cp | inm-cp | inm-cp | mni-pc | imn-pc | min-cp | nmi-pc | inm-pc | min-cp | min-pc | nim-pc |

### wine, wine (20 formulations)

| | xsb | swi | clingo | picat | ciao | yap | souffle | souffle-c | nemo | flowlog | jena | drools |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| best | 1.31 | 2.50 | 2.12 | 16.31 | - | - | 1.45 | 1.00 | 3.70 | 1.20 | - | 31.99 |
| median | 1.52 | 2.95 | 2.28 | 23.13 | - | - | 1.63 | 1.13 | 4.03 | 1.35 | - | 35.63 |
| worst | 2.50 | 6.32 | 4.26 | 45.66 | - | - | 2.68 | 1.64 | 7.03 | 2.61 | - | 47.59 |
| | random12 | random19 | random02 | random11 |  |  | random14 | random14 | random02 | random07 |  | random16 |

