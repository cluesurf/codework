-- Construct a heterogeneous tuple and read elements by positional index
seed = LOAD 'seed.csv' USING PigStorage(',') AS (id:int);

pairs = FOREACH seed GENERATE ('Ada', 1843) AS entry;
unpacked = FOREACH pairs GENERATE
    entry.$0 AS name,
    entry.$1 AS year;

DUMP unpacked;
