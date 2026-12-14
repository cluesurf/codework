-- Pig infers intermediate expression and aggregate types from input schemas
numbers = LOAD 'nums.csv' USING PigStorage(',') AS (n:int);

doubled = FOREACH numbers GENERATE n * 2 AS d;
grouped = GROUP doubled ALL;
total = FOREACH grouped GENERATE SUM(doubled.d) AS sum_doubled;

-- For [1, 2, 3], total yields 12 with inferred long sum type
DUMP total;
