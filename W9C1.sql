-- Cases:
--	1. Both tables cannot be in memoy simultaneously
--  2. Tables 1 and 2 can both sit in memory at the same time
--	Case 1 is the more common one.

-- In case 2, it doesn't really matter what join you use

---------- Sort-Merge Join ----------
-- Sort on a field --> then merge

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

-- If the final merged table is too large to be stored in memory
-- an external sorting algorithm will be required

---------- Two-Way Merge Sort ----------
-- Two way merge sort will sort one page, 
-- combine two pages and sort them, until everything
-- has been sorted

-- At any point in tim, two way merge sort uses no more
-- than three pages to sort.

---------- External Merge Sort ----------
-- 