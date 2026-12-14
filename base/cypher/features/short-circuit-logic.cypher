WITH 0 AS divisor, 10 AS dividend
WITH
  (divisor <> 0 AND (dividend % divisor = 0)) AS safeDivides,
  (true OR (1 / 0 = 1)) AS shortCircuitedOr
RETURN safeDivides, shortCircuitedOr;
