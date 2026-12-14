-- Untyped load yields bytearray (gradual unknown) until cast at the typed boundary
raw_inputs = LOAD 'raw.tsv' USING PigStorage('\t') AS (raw_val);

-- Valid integer 21 casts cleanly to int; non-numeric 'bad' fails conversion to NULL
doubled = FOREACH raw_inputs GENERATE
    (int)raw_val AS parsed_int,
    ((int)raw_val) * 2 AS double_count;

DUMP doubled;
