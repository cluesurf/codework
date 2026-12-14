-- Arbitrary-precision biginteger values grow beyond 64-bit limits
seed = LOAD 'seed.csv' USING PigStorage(',') AS (id:int);

big_nums = FOREACH seed GENERATE
    (1024BI * 1024BI * 1024BI * 1024BI * 1024BI
     * 1024BI * 1024BI * 1024BI * 1024BI * 1024BI) AS two_pow_100,
    (265252859812191058636308480000000BI) AS fact_30;

DUMP big_nums;
