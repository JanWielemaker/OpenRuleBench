use test;

create table result as 
select att1.col1 as x, att1.col3 as t, att2.col3 as y, att3.col3 as a, att4.col3 as m
from att att1, att att2, att att3, att att4
where att1.col2 = 'title' and att2.col2 = 'year' and att3.col2 = 'author' and att4.col2 = 'month' and
      att1.col1 = att2.col1 and att1.col1 = att3.col1 and att1.col1 = att4.col1;
