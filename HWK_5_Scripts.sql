---------- 2 ----------
CREATE TABLE agent2 AS
TABLE agent
WITH NO DATA;

INSERT INTO agent2 
SELECT *
FROM agent;

create index on agent2(salary);

explain SELECT A2.first, A2.last
FROM agent2 A2
WHERE A2.salary < 10000;
-- The index was NOT used.

explain SELECT A2.first, A2.last
FROM agent2 A2
WHERE A2.salary < 50000;
-- The index was used.

explain SELECT A2.first, A2.last
FROM agent2 A2
WHERE A2.salary < 100000; 
-- The index was not used.

explain SELECT A2.first, A2.last
FROM agent2 A2
WHERE A2.agent_id < 100000;
-- The index was not used.

drop table agent2;

---------- 3 ----------

select a.first, a.last, a.clearance_id
from agent a, securityclearance s
where a.clearance_id = s.sc_id;

-- a)
	select   relname, 
		     relpages, 
		     reltuples
	from     pg_class
	where    relname in ('agent', 'securityclearance')
	order by relname;

-- b)
	