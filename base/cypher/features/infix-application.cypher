WITH 3 AS divisor, 12 AS dividend
WITH divisor, dividend,
     (dividend % divisor = 0) AS divides,
     (divisor IN [2, 3, 4, 6]) AS isFactor
RETURN divides, isFactor;
