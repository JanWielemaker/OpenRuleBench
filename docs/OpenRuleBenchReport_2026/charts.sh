#!/bin/bash
# Create charts/*.svg and charts/*.pdf from the results in ../../compare.
# Needs rsvg-convert and compare.pl of the SWI-Prolog benchmarks: see
# ../../compare/README.md.  Extra arguments are passed to chart.pl.

cd "$(dirname "$0")" && mkdir -p charts
R=../../compare
PROLOG=swi,xsb,yap,ciao,picat
RULES=swi,xsb,clingo,souffle,souffle-c,nemo,flowlog,jena,drools
JOINS='^large-joins'
TC='^recursion/tc'
SG='^(recursion/(sg|wine)|stratified)'

chart()                 # name metric systems tests file ...
{ local name=$1 metric=$2 systems=$3 tests=$4; shift 4
  "${SWIPL:-swipl}" $R/chart.pl --metric=$metric --max=32 --systems=$systems \
      "--tests=$tests" -o charts/$name.svg "$@" &&
  rsvg-convert -f pdf -o charts/$name.pdf charts/$name.svg
}

chart xsb-swi-1 total swi,xsb '^(compound|indexing|large|lubm|nonstrat)' $R/results.json
chart xsb-swi-2 total swi,xsb '^(recursion|stratified|wordnet)' $R/results.json
chart variant total swi,swi-variant,xsb,xsb-variant '^recursion' \
      $R/results.json $R/results-variant.json
for t in joins:"$JOINS" tc:"$TC" sg:"$SG"; do
  chart prolog-${t%%:*} process $PROLOG "${t#*:}" $R/engines-results.json
  chart rules-${t%%:*}  process $RULES  "${t#*:}" $R/engines-results.json
done
