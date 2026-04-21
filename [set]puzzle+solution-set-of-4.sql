-- tab = puzzle+solution
with symbols as
  (          select 'oval'     symbol   from dual
   union all select 'squiggle'          from dual
   union all select 'diamond'           from dual
   union all select 'square'            from dual -- fourth symbol
  )
,    colors   as
 (           select 'green'    color    from dual
   union all select 'purple'            from dual
   union all select 'red'               from dual
   union all select 'yellow'            from dual -- fourth color
  )
,    shadings as
 (           select 'filled'   shading  from dual
   union all select 'striped'           from dual
   union all select 'open'              from dual
   union all select 'dotted'            from dual -- fourth shading
  )
,    numbers  as
 (           select 1          quantity from dual
   union all select 2                   from dual
   union all select 3                   from dual
   union all select 4                   from dual -- fourth quantity
  )
,    deck     as
  (select symbol, color, shading, quantity
   from       symbols
   cross join colors
   cross join shadings
   cross join numbers
  )
,    puzzle   as
  (select rownum as cardno, symbol, color
        , shading         , quantity
   from   (select *
           from   deck
           order  by dbms_random.value
          )
   -- increase this number to increase the number of sets present
   where  rownum <= 20
  )
,    solution as
  (select cards1.symbol   as symbol1
        , cards1.color    as color1
        , cards1.shading  as shading1
        , cards1.quantity as quantity1
        , cards2.symbol   as symbol2
        , cards2.color    as color2
        , cards2.shading  as shading2
        , cards2.quantity as quantity2
        , cards3.symbol   as symbol3
        , cards3.color    as color3
        , cards3.shading  as shading3
        , cards3.quantity as quantity3
        , cards4.symbol   as symbol4
        , cards4.color    as color4
        , cards4.shading  as shading4
        , cards4.quantity as quantity4
   from   puzzle cards1
   join   puzzle cards2 
     on   cards1.cardno < cards2.cardno
   join   puzzle cards3 
     on   cards2.cardno < cards3.cardno
   join   puzzle cards4 
     on   cards3.cardno < cards4.cardno
   where  1=1
   and    (   (    cards1.symbol   =  cards2.symbol 
               and cards2.symbol   =  cards3.symbol
               and cards3.symbol   =  cards4.symbol
              )
           or (    cards1.symbol   <> cards2.symbol
               and cards1.symbol   <> cards3.symbol 
               and cards1.symbol   <> cards4.symbol
               and cards2.symbol   <> cards3.symbol 
               and cards2.symbol   <> cards4.symbol 
               and cards3.symbol   <> cards4.symbol
              )
          )
   and    (   (    cards1.color    =  cards2.color 
               and cards2.color    =  cards3.color
               and cards3.color    =  cards4.color
              )
           or (    cards1.color    <> cards2.color
               and cards1.color    <> cards3.color 
               and cards1.color    <> cards4.color
               and cards2.color    <> cards3.color 
               and cards2.color    <> cards4.color
               and cards3.color    <> cards4.color
              )
          )
   and    (   (    cards1.shading  =  cards2.shading 
               and cards2.shading  =  cards3.shading
               and cards3.shading  =  cards4.shading
              )
           or (    cards1.shading  <> cards2.shading
               and cards1.shading  <> cards3.shading 
               and cards1.shading  <> cards4.shading
               and cards2.shading  <> cards3.shading 
               and cards2.shading  <> cards4.shading
               and cards3.shading  <> cards4.shading
              )
          )
   and    (   (    cards1.quantity =  cards2.quantity 
               and cards2.quantity =  cards3.quantity
               and cards3.quantity =  cards4.quantity
              )
           or (    cards1.quantity <> cards2.quantity
               and cards1.quantity <> cards3.quantity 
               and cards1.quantity <> cards4.quantity
               and cards2.quantity <> cards3.quantity 
               and cards2.quantity <> cards4.quantity 
               and cards3.quantity <> cards4.quantity
              )
          )
  )
select 'puzzle'    
     , puzzle.symbol  as symbol1,  puzzle.color    as color1
     , puzzle.shading as shading1, puzzle.quantity as quantity1
     , null           as symbol2,  null            as color2
     , null           as shading2, null            as quantity2
     , null           as symbol3,  null            as color3
     , null           as shading3, null            as quantity3
     , null           as symbol4,  null            as color4
     , null           as shading4, null            as quantity4
from   puzzle
union  all
select 'solution'     as what
     ,                   symbol1,                     color1
     ,                   shading1,                    quantity1
     ,                   symbol2,                     color2
     ,                   shading2,                    quantity2
     ,                   symbol3,                     color3
     ,                   shading3,                    quantity3
     ,                   symbol4,                     color4
     ,                   shading4,                    quantity4
from   solution
/
