with colors
as
(select 'red' color from dual union all
 select 'purple' from dual union all
 select 'green' from dual
)
select * from colors;
