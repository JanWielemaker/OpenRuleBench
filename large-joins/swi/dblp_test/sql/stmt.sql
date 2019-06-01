use test;

create table att (col1 text, col2 text, col3 text, index using hash (col1(50)));

load data local infile '/home/sliang/workspace/silk/tests/large-program/xsb/dblp_test/dblp_data.sql' into table att;
