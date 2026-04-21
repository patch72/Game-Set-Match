with numbers as
(select 1 qty from dual union all
 select 2 from dual union all
 select 3 from dual
)
select * from numbers;
