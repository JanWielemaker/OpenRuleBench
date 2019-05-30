LENGTHS='16 17 18 19 20'

createFile()
{
echo '(open "'$result_file'" output' 'a)' >> temp.clp
echo '(bind ?starttime_wall (time))' >> temp.clp
echo '(bind ?starttime_cpu (cputime))' >> temp.clp
echo '(bitrev ' $i ')' >> temp.clp
echo '(bind ?endtime_cpu (cputime))' >> temp.clp
echo '(bind ?endtime_wall (time))' >> temp.clp
echo '(bind ?walltime (- ?endtime_wall ?starttime_wall))' >> temp.clp
echo '(bind ?cputime (- ?endtime_cpu ?starttime_cpu))' >> temp.clp
echo '(printout output "computing cputime: " ?cputime crlf)' >> temp.clp
echo '(printout output "computing walltime: " ?walltime crlf)' >> temp.clp
echo '(close output)' >> temp.clp
}

result_file=bitrev_result.txt
rm -f $result_file

for i in $LENGTHS; do
    echo 'length: ' $i >> $result_file
    cat bitrev.raw >> temp.clp
    createFile $i
    ../../scripts/script.sh $result_file jess ./temp.clp
    rm -f temp.clp
done
