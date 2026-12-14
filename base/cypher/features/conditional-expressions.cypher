WITH 22 AS temp
WITH
  CASE
    WHEN temp >= 30 THEN "hot"
    WHEN temp >= 15 THEN "mild"
    ELSE "cold"
  END AS tier
RETURN tier;
