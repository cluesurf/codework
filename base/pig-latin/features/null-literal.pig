-- Distinguish built-in NULL from empty strings or zero via IS NULL
users = LOAD 'users.tsv' USING PigStorage('\t') AS (nickname:chararray);

-- Bind an explicit NULL value and fall back to 'guest' when absent
with_null = FOREACH users GENERATE
    (chararray)NULL AS empty_nick,
    (nickname IS NULL ? 'guest' : nickname) AS display_name;

DUMP with_null;
