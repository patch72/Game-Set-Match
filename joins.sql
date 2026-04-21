-- tab = inner join
select h.*
      ,c.color
  from hand h
  join colors c on (c.color = h.color);
-- tab = left outer join
select h.*
      ,c.color
  from hand h
  left outer join colors c on (c.color = h.color);
-- tab = right outer join
select h.*
      ,c.color
  from hand h
 right outer join colors c on (c.color = h.color);
-- tab = full outer join
select h.*
      ,c.color
  from hand h
  full outer join colors c on (c.color = h.color);
-- tab = left anti join
select h.*
      ,c.color
  from hand h
  left outer join colors c on (c.color = h.color)
 where c.color is null;
-- tab = right anti join
select h.*
      ,c.color
  from hand h
 right outer join colors c on (c.color = h.color)
 where h.color is null;
-- tab = full outer join
select h.*g
      ,c.color
  from hand h
  full outer join colors c on (c.color = h.color)
 where c.color is null
    or h.color is null;
