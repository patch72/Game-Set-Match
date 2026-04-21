with shadings as
(select 'solid' shading from dual union all
 select 'striped' from dual union all
 select 'open' from dual
)
select * from shadings;
