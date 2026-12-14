-- Pig constructs a lazy DAG and streams only what LIMIT 4 requires on DUMP
naturals = LOAD 'naturals.csv' USING PigStorage(',') AS (n:int);

evens = FILTER naturals BY n % 2 == 0;
first_four = LIMIT evens 4;

-- Execution begins lazily here and yields 2, 4, 6, 8
DUMP first_four;
