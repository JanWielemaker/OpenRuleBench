cd ../data
make syslist=cyc
cd ../cyc

TESTFILES='../data/tc_d*_parsize*_cyc_*.cyc'

rm -f tc_result_raw.txt
for i in $TESTFILES; do
	echo '(progn' >> test_cyc.cyc
        echo '  (csetq *index-convert-simple-threshold*  -1' >> test_cyc.cyc
        echo '         *index-convert-complex-threshold* 0)' >> test_cyc.cyc
        echo '  (csetq *prefer-rule-set-over-flags?* t)' >> test_cyc.cyc
        echo '  (progn' >> test_cyc.cyc
        echo '    (optimize-constant-index-table 2000)' >> test_cyc.cyc
        echo '    (optimize-assertion-content-table 60000)))' >> test_cyc.cyc
        echo '' >> test_cyc.cyc
        echo '(time (load-api "declarations.lisp"))' >> test_cyc.cyc
        echo '(time (load-api "'"$i"'"))' >> test_cyc.cyc
        echo '(csetq *forward-inference-enabled?* t)' >> test_cyc.cyc
        echo '' >> test_cyc.cyc
        echo '(time (clet ((query-properties' >> test_cyc.cyc
        echo '        '"'"'(:metrics (:answer-count :time-to-first-answer :total-time :time-per-answer)))' >> test_cyc.cyc
        echo '       (mt #$BaseKB)' >> test_cyc.cyc
        echo '       (nodes (new-cyc-query '"'"'(#$isa ?NODE #$node-type) mt '"'"'(:return (:template ?NODE))))' >> test_cyc.cyc
        echo '       results)' >> test_cyc.cyc
        echo '  (cdolist (node nodes)' >> test_cyc.cyc
        echo '    (clet ((query `(#$tc-predicate ,node ?WHAT))' >> test_cyc.cyc
        echo '           (metrics (nth-value 3 (new-cyc-query query mt query-properties))))' >> test_cyc.cyc
        echo '      (force-format t "~%~6S ~S" node metrics)' >> test_cyc.cyc
        echo '      (cpush (list node metrics) results)))' >> test_cyc.cyc
        echo '  (nreverse results)))' >> test_cyc.cyc
        echo '' >> test_cyc.cyc
        echo '(exit)' >> test_cyc.cyc
        echo "$i" >> tc_result_raw.txt
        ../../scripts/script.sh tc_result_raw.txt run-cyc.sh < test_cyc.cyc >> tc_result_raw.txt
done

python result_convert.py
