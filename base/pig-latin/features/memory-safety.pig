-- Safe tuple and bag projections with zero raw pointers or manual frees
values = LOAD 'vector.csv' USING PigStorage(',') AS (v:int);

grouped = GROUP values ALL;
total = FOREACH grouped GENERATE SUM(values.v) AS slice_sum;

-- Derive an updated bag without aliasing or invalidating the summed relation
updated = FOREACH values GENERATE v + 1 AS v;
DUMP total;
DUMP updated;
