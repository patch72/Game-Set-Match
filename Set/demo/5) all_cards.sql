with colors
as
(select 'red' color from dual union all
 select 'purple' from dual union all
 select 'green' from dual
)
, symbols as
(select 'diamond' symbol from dual union all
 select 'squiggle' from dual union all
 select 'oval' from dual
)
, shadings as
(select 'solid' shading from dual union all
 select 'striped' from dual union all
 select 'open' from dual
)
, numbers as
(select 1 qty from dual union all
 select 2 from dual union all
 select 3 from dual
)
select color
      , symbol
      , shading
      , qty
  from colors
  cross join symbols
  cross join shadings
  cross join numbers
