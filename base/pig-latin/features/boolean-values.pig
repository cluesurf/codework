-- Distinct boolean literals and logical NOT, AND, OR operators
flags = LOAD 'flags.tsv' USING PigStorage('\t')
    AS (is_ready:boolean, has_error:boolean, code:int);

evaluated = FOREACH flags GENERATE
    (is_ready AND NOT has_error) AS can_run,
    (NOT is_ready OR has_error) AS blocked,
    (code == 1) AS code_is_one;

DUMP evaluated;
