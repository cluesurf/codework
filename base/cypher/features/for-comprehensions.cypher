WITH [1, 2, 3] AS xs, [10, 20] AS ys
UNWIND xs AS x
UNWIND ys AS y
WITH x, y
WHERE (x + y) % 2 = 0
RETURN collect([x, y]) AS pairs;
