-- Explicit 32-bit int and 64-bit long fixed-width integer types
seed = LOAD 'seed.csv' USING PigStorage(',') AS (id:int);

widths = FOREACH seed GENERATE
    (int)127 AS small_i32,
    (int)65535 AS port_i32,
    1000000000000L AS counter_i64,
    4 AS int_bytes,
    8 AS long_bytes;

DUMP widths;
