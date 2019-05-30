mysql -uxsb -pxsb < createTables.sql

../../scripts/script.sh result_raw.txt benchmark.sh testDB.xml

mysql -uxsb -pxsb < dropTables.sql

