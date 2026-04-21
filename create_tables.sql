clear screen
set serveroutput on size unlimited

drop table colors purge
/

create table colors as (
select 'red' color
  from dual
union all
select 'green'
  from dual
union all
select 'purple'
  from dual
)
/
drop table items purge
/
create table items as (
select 1 item
  from dual
union all
select 2
  from dual
union all
select 3
  from dual
)
/
drop table fillings purge
/
create table fillings as (
select 'outline' filling
  from dual
union all
select 'striped'
  from dual
union all
select 'closed'
  from dual
)
/
drop table shapes purge
/
create table shapes as (
select 'oval' shape
  from dual
union all
select 'diamond'
  from dual
union all
select 'squiggle'
  from dual
)
/
drop table cards purge
/
create table cards as
select item, filling, color, shape
  from items
 cross join fillings
 cross join colors
 cross join shapes
/
select count(*) from items
/
select count(*) from fillings
/
select count(*) from colors
/
select count(*) from shapes
/
select count(*) from cards
/
