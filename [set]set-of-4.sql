with symbols  as
(          select 'diamond'  symbol  from dual
 union all select 'squiggle'         from dual
 union all select 'oval'             from dual
 union all select 'square'           from dual -- fourth symbol
)
,    colors   as
(          select 'red'      color   from dual
 union all select 'purple'           from dual 
 union all select 'green'            from dual 
 union all select 'yellow'           from dual -- fourth color
)
,    shadings as
(          select 'solid'    shading from dual 
 union all select 'striped'          from dual 
 union all select 'open'             from dual 
 union all select 'dotted'           from dual -- fourth shading
)
,    numbers  as
(          select 1          qty     from dual
 union all select 2                  from dual 
 union all select 3                  from dual 
 union all select 4                  from dual -- fourth quantity
)
,    all_cards as
(select color
      , symbol
      , shading
      , qty
 from       colors
 cross join symbols
 cross join shadings
 cross join numbers
)
, cards as
(select rownum cardno
      , color
      , symbol
      , shading
      , qty
 from (select color
            , symbol
            , shading
            , qty
       from   all_cards
       order  by dbms_random.value
      )
  -- select more cards to increase the chances of finding sets
  where rownum <= 20 
)
select cards.cardno cards1_cardno
     , cards.symbol cards1_symbol
     , cards.color cards1_color
     , cards.shading cards1_shading
     , cards.qty cards1_qty
     , null cards2_cardno
     , null cards2_symbol
     , null cards2_color
     , null cards2_shading
     , null cards2_qty
     , null cards3_cardno
     , null cards3_symbol
     , null cards3_color
     , null cards3_shading
     , null cards3_qty
     , null cards4_cardno -- fourth card
     , null cards4_symbol -- fourth card
     , null cards4_color -- fourth card
     , null cards4_shading -- fourth card
     , null cards4_qty -- fourth card
     , 'puzzle' what
from   cards
union all
select *
  from (select cards1.cardno cards1_cardno
             , cards1.symbol cards1_symbol
             , cards1.color cards1_color
             , cards1.shading cards1_shading
             , cards1.qty cards1_qty
             , cards2.cardno cards2_cardno
             , cards2.symbol cards2_symbol
             , cards2.color cards2_color
             , cards2.shading cards2_shading
             , cards2.qty cards2_qty
             , cards3.cardno cards3_cardno
             , cards3.symbol cards3_symbol
             , cards3.color cards3_color
             , cards3.shading cards3_shading
             , cards3.qty cards3_qty
             , cards4.cardno cards4_cardno -- fourth card
             , cards4.symbol cards4_symbol -- fourth card
             , cards4.color cards4_color -- fourth card
             , cards4.shading cards4_shading -- fourth card
             , cards4.qty cards4_qty -- fourth card
             , 'solution' what
         from cards cards1
            , cards cards2
            , cards cards3
            , cards cards4 -- fourth card
        where cards1.cardno < cards2.cardno
          and cards2.cardno < cards3.cardno
          and cards3.cardno < cards4.cardno -- fourth card
       )
 where ((    cards1_symbol = cards2_symbol 
         and cards2_symbol = cards3_symbol
         and cards3_symbol = cards4_symbol
        )
        or
        (    cards1_symbol <> cards2_symbol
         and cards1_symbol <> cards3_symbol
         and cards1_symbol <> cards4_symbol -- fourth card
         and cards2_symbol <> cards3_symbol
         and cards2_symbol <> cards4_symbol -- fourth card
         and cards3_symbol <> cards4_symbol -- fourth card
        )
       )
   and ((    cards1_color = cards2_color
         and cards2_color = cards3_color
         and cards3_color = cards4_color -- fourth card
        )
        or
        (    cards1_color <> cards2_color
         and cards1_color <> cards3_color
         and cards1_color <> cards4_color -- fourth card
         and cards2_color <> cards3_color
         and cards2_color <> cards4_color -- fourth card
         and cards3_color <> cards4_color -- fourth card
        )
       )
   and ((    cards1_shading = cards2_shading
         and cards2_shading = cards3_shading
         and cards3_shading = cards4_shading -- fourth card
        )
        or
        (    cards1_shading <> cards2_shading
         and cards1_shading <> cards3_shading
         and cards1_shading <> cards4_shading -- fourth card
         and cards2_shading <> cards3_shading
         and cards2_shading <> cards4_shading -- fourth card
         and cards3_shading <> cards4_shading -- fourth card
        )
       )
   and ((    cards1_qty = cards2_qty
         and cards2_qty = cards3_qty
         and cards3_qty = cards4_qty -- fourth card
        )
        or
        (    cards1_qty <> cards2_qty
         and cards1_qty <> cards3_qty
         and cards1_qty <> cards4_qty -- fourth card
         and cards2_qty <> cards3_qty
         and cards2_qty <> cards4_qty -- fourth card
         and cards3_qty <> cards4_qty -- fourth card
        )
       )
 order by what
        , cards1_cardno
        , cards2_cardno
        , cards3_cardno
        , cards4_cardno -- try with four cards
 ;
