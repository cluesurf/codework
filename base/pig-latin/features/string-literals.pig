-- Quoted string literal with escaped double quotes and trailing newline
seed = LOAD 'one.txt' AS (id:int);

greeting_rel = FOREACH seed GENERATE
    'Hello, "world"\n' AS greeting,
    SIZE('Hello, "world"\n') AS char_count;

DUMP greeting_rel;
