-- Macro that doubles each numeric value in an input relation
DEFINE double_value(items) RETURNS doubled {
    $doubled = FOREACH $items GENERATE
        n * 2 AS result; -- multiply each input by 2
};

values = LOAD 'numbers.csv' USING PigStorage(',') AS (n:int);
out = double_value(values); -- invoke macro on loaded rows
DUMP out;
