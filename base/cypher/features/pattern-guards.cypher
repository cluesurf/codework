UNWIND [[5, 5], [8, 3], [2, 9]] AS pair
WITH pair[0] AS x, pair[1] AS y
RETURN x, y,
  CASE
    WHEN x = y THEN "equal"
    WHEN x > y THEN "greater"
    WHEN x < y THEN "less"
  END AS relation;
