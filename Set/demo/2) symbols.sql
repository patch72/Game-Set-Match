with symbols as
(select 'diamond' symbol from dual union all
 select 'squiggle' from dual union all
 select 'oval' from dual
)
select * from symbols;
