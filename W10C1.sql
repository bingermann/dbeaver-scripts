---------- Query Optimization ----------
-- 1. Translate SQL query into a query tree
-- 2. Generate other, equivalent query trees (relational algebra)
-- 3. For each tree in the forest
--		Select an algorithm for each operator to make a plan
--		Estimate the cost of the plan
-- 4. Choose the plan with the lowest estimated cost

-- RA uses sets (no duplicates)
-- SQL uses bags (can have duplicates)

-- Physical plan - how the db executes the query
-- Each tree in the forest may have tens of physical plans

-- Equivalence symbol (≡)

select distinct b.title
from authors a, books b
where a.id = b.authorid
and a.age = 5
and b.pagecount > 1000;

----- Relational Algebra Tree -----
----- 	 for above query	  -----
-- 	π(title)
--	  	|
-- σ(age = 50 ∧ pagecount > 1000)
--		|
-- 		⨝
--	id = authorid
--	  /	  \
-- authors books

----- Pushing Select -----
-- When you puhs the select past a join, 
-- it selects with a predicate and reduces
-- the amount of rows that are pusehd into 
-- a join

-- Helpful in most cases, unless you are going to need to
-- return just abotu everything from a table (ex. pagecount > 1)
-- at which point it would be better to use an index nested loop

-- 	π(title)
--	  	|
-- σ(age = 50)
--		|
-- 		⨝
--	id = authorid
--	  /	    \
-- authors  σ(pagecount > 1000) <- select pushed down
--			 |
--			books

-- And also push down the age selection

-- 		  π(title)
--	  		  |
-- 			  ⨝
--		id = authorid	(Now the amount of items hitting
--	  	/	        \ 	 the join have been reduced) 
-- σ(age = 50)  σ(pagecount > 1000) 
--		|				 |
--	 authors		   books

-- Joins COMMUTE, which means they can be switched
-- and still get the same answer. This could be used
-- to select the proper table to be on the outside (the smaller)

----- Optimizing algorithms -----
-- For each tree, select algorithms to use on each step

-- On-the-fly means that we evaluate the operator in memory.
-- 	It doesnt introdcue any extra I/O cost
--	One pass, one tuple at a time
--	Can only be done though if the rows are in memory
--	and don't need to be rescanned
--	Doesn't work on unsorted input or aggregation

-- Scan is obvious, we scan a table (or ither inputs?)



































