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


-- Question 4
--	Find the 25th, 50th, and 75th percentile values for salaries in the agent 
--	table. (For instance, the 50th percentile value is the smallest number, n 
--	such that 50% of the rows have salary value less than or equal to n.)

select 	percentile_disc(0.25) within group (order by salary) as "25%",
	   	percentile_disc(0.50) within group (order by salary) as "50%",
	   	percentile_disc(0.75) within group (order by salary) as "75%"
from 	agent;

select * from agent where salary = 89643;
-- Question 5
--	Give an estimate of the number of rows in agent with salary < 92000, 
--	assuming a uniform distribution in each quartile determined in 
--	Question 4. Explain how you derived your estimate. (Uniform distribution 
--	means values are evenly distributed between the min and max.)

