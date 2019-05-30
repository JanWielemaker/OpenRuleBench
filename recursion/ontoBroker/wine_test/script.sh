rm -f wine_01.xml_results.txt
../../../scripts/script.sh wine_01.xml_results.txt benchmark.sh wine_01.xml
python result_convert.py
