-- Question 1:
-- a) Write a SQL query using the spy schema for which you believe 
--	  it would be efficient to use hash join

SELECT A.first, A.last, A.agent_id
FROM agent A, affiliationrel R
WHERE A.agent_id = r.agent_id;

-- c) 
explain SELECT A.first, A.last, A.agent_id
FROM agent A, affiliationrel R
WHERE A.agent_id = r.agent_id;

-- Question 2
-- Determine the min and max salary values in the agent table, and the
-- number of rows in that table

select min(salary), max(salary), count(*) as Rows
from agent;

-- Question 3
--  Give an estimate for the number of rows in agent with salary < 92000, 
--	assuming a uniform distribution of salaries between min and max salary.

select count(*)
from agent
where  salary < 92000;