-- Exact base-10 bigdecimal arithmetic avoids binary float drift
seed = LOAD 'seed.csv' USING PigStorage(',') AS (id:int);

exact = FOREACH seed GENERATE
    (0.1BD + 0.2BD) AS decimal_sum,
    (19.99BD * 3BD) AS line_total,
    ((0.1BD + 0.2BD) == 0.3BD) AS matches_exact;

-- Produces 0.3, 59.97, and true
DUMP exact;
