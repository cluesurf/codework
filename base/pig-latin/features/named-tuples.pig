-- Access a named tuple by both field name (point.x) and position (point.$1)
points = LOAD 'points.tsv' USING PigStorage('\t')
    AS (point:tuple(x:int, y:int));

sums = FOREACH points GENERATE
    point.x AS x_coord,
    point.$1 AS y_coord,
    point.x + point.$1 AS total;

DUMP sums;
