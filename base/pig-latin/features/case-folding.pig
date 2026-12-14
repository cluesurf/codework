-- Pig Latin folds keyword and operator case while keeping aliases consistent
seed = load 'seed.tsv' using PigStorage('\t') as (TotalCount:int);

step1 = Foreach seed Generate TotalCount + 1 As TotalCount;
step2 = FOREACH step1 GENERATE TotalCount + 1 AS TotalCount;

-- Keywords LOAD/load, FOREACH/Foreach, and DUMP/dump all resolve identically
dump step2;
