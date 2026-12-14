-- Parameterized Pig macro expanding maximum comparison inline
DEFINE max_value(in_rel, left_expr, right_expr) RETURNS out_rel {
    $out_rel = FOREACH $in_rel GENERATE
        (($left_expr) > ($right_expr) ? ($left_expr) : ($right_expr)) AS result;
};

seed = LOAD 'seed.csv' USING PigStorage(',') AS (id:int);
m1 = max_value(seed, 10, 25);
m2 = max_value(seed, 3 + 4, 6);
DUMP m1;
DUMP m2;
