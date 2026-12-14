-- IEEE-754 double arithmetic for circle area and special float guards
circles = LOAD 'radii.csv' USING PigStorage(',') AS (radius:double);

results = FOREACH circles GENERATE
    3.141592653589793 * radius * radius AS area,
    (1.0 / 0.0) AS div_by_zero,
    (0.0 / 0.0) AS indeterminate;

-- For radius 2.5, area is approximately 19.634954084936208
DUMP results;
