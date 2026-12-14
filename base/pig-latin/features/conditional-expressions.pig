-- Inline bincond conditional expression assigns tier directly
readings = LOAD 'temps.csv' USING PigStorage(',') AS (temp:int);

classified = FOREACH readings GENERATE
    temp,
    (temp >= 30 ? 'hot' : (temp >= 15 ? 'mild' : 'cold')) AS tier;

DUMP classified;
