// Compute doubleValue(n) by multiplying the input by 2
WITH 21 AS n
WITH n * 2 AS doubled
RETURN doubled AS doubleValue; // multiply n by 2
