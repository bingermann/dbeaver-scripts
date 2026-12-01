-- Cases:
--	1. A and B do not both fit in memory at the same time
--  2. A and B can both sit in memory at the same time
--  3. Only one of either A or B can fit in memory

-- In case 2, it doesn't really matter what join you use

---------- Sort-Merge Join ----------
-- Sort on a field --> then merge

-- Why sort on the join attribute?
--	Sort join merge can be thought of like sorting two
--	alphebetically sorted phone books.
--	If both relations are sorted on the join attribute,
--	matching tuples are guaranteed to be alligned in order.

-- 1. Check join attribute on table A
-- 2. Check each join attribute on table B for a match
-- 3. If a match is made, create merged row in merge table

-- Cost = Cost_to(Sort A + Sort B + Merge)

-- M = 1000 pages in A
-- B = 500 pages in B

-- If sqrt(M) < BP(buffer pages), then the cost is 
--			3(M+N)
--	2*M to sort A
--	2*N to sort B
-- 	M+N to merge
--		(2M)+(2N)+(1M+1N) --> 3(M+N)

-- If the final merged table is too large (the allocated
-- buffere pages are not enough to cover the join) an
-- external sorting algorithm will be required.

---------- External Sorting ----------
-- Pass 0: 	  Read the pages into memory, sort them
-- 		   	  then write them to the disk
-- Pass 1->N: Merge runs until everything is sorted
--			  and written to disk.

----- Two-Way Merge Sort -----
-- Two way merge sort will sort one page, 
-- combine two pages and sort them, until everything
-- has been sorted

-- At any point in time, two way merge sort uses no more
-- than THREE pages to sort.

-- Reading and writing are disk operations and counted
-- in the cost of the merge. Sorting is not counted
-- and is a CPU operation. 
-- Read -> Sort -> Merge on 7 pages is only 14 ops
-- where the disk is concerned

-- Total # passes = 1(Pass 0) + log base2 (# pages)


-------------------------------------------------------------------


----- External Merge Sort -----
-- Merge sort with more buffers
-- Merge can be completed faster

-- Can sort in 2 passes IF sqrt(#pages) < BP(sqrt(#pages) < BP)

--- Cost ----
-- External sorting A in 2 passes
--	2 passes * 2 buffer pages * #pages (M) = 4M
-- External sorting B = same as A but for N
-- Joining A and B = M + N
-- Total == 5M + 5N = 5(M+N)

-- To improve this, rather than merging, writing to disk, then
-- joining, you could just merge it WHILE joining, skipping
-- one round of writing to the disk

-- This optimized algorithm will cost:
--	2M to sort A
-- 	2N to sort B
-- 	M+N to merge and join
-- Total is 3(M+N)

-- M = 1000      N = 500      BP = 50
-- sqrt(M) = sqrt(1000) = 31.56... < BP(50)
-- 3*(1000+500) = 4,500 I/Os

---------- Hash Join ----------
-- Has join works best when only one relation fits in memory
-- (The other is too large to fit)

-- First we build a hash table on the join attribute 
-- from the table that fits in memory
-- The hash value becomes the key
-- Hash tables has complexity O(1)

-- Second, take the join attribute from B, hash it, then 
-- probe the has table made on A

-- Simple case is M+N
--	Requires M <= BP OR N <= BP

-- Harder Case cost is 3(M+N)
--	Requires sqrt(M) <= BP OR sqrt(N) <= BP








