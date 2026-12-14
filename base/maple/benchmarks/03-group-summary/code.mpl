GroupSummary := proc(records::list)
    local buckets, row, category, val, keys, key, values, n, mean_val, median_val, std_val, results;
    buckets := table():
    for row in records do
        category := row[1];
        val := evalf(row[2]);
        if assigned(buckets[category]) then
            buckets[category] := [op(buckets[category]), val];
        else
            buckets[category] := [val];
        end if;
    end do;

    keys := sort([indices(buckets, 'nolist')]);
    results := [];
    for key in keys do
        values := buckets[key];
        n := nops(values);
        mean_val := evalf(Statistics:-Mean(values));
        median_val := evalf(Statistics:-Median(values));
        std_val := `if`(n <= 1, 0.0, evalf(Statistics:-StandardDeviation(values)));
        results := [op(results), [key, n, mean_val, median_val, std_val]];
    end do;
    return results;
end proc:
