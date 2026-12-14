-- Pig Latin compiles high-level dataflow scripts into Tez/Spark/MapReduce plans
people = LOAD 'names.tsv' USING PigStorage('\t') AS (name:chararray);

greeted = FOREACH people GENERATE
    CONCAT('Hello, ', name, '!') AS message;

-- Emit compiled logical, physical, and backend execution plan
EXPLAIN greeted;
DUMP greeted;
