// Cypher folds case on keywords and built-in function names
with 0 as totalCount
unwind [1, 1] as delta
With totalCount + Count(delta) As incremented
RETURN incremented AS TOTALCOUNT;
