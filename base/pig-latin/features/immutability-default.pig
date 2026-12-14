-- Relations are immutable by default; each step derives a new relation
seed = LOAD 'seed.csv' USING PigStorage(',') AS (id:int);

base_rel = FOREACH seed GENERATE 10 AS base;
next_rel = FOREACH base_rel GENERATE base, base + 5 AS next;

counter = FOREACH seed GENERATE 0 AS count;
counter = FOREACH counter GENERATE count + 1 AS count;
counter = FOREACH counter GENERATE count + 1 AS count;
DUMP next_rel;
DUMP counter;
