-- Rebind a relation alias across sequential dataflow transformations
init = LOAD 'seed.csv' USING PigStorage(',') AS (id:int);

score = FOREACH init GENERATE 10 AS value;
score = FOREACH score GENERATE value + 15 AS value;
score = FOREACH score GENERATE 40 AS value;

DUMP score;
