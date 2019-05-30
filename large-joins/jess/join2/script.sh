# transfer rules and facts into jess syntax
python xsb2jess_rule.py join2_data.raw join2_data.clp join2_test.raw join2_test.clp

# copy the time file 
cat join2_time.clp >> join2_test.clp

# run the query
rm -f result.txt
../../../scripts/script.sh result.txt jess join2_test.clp