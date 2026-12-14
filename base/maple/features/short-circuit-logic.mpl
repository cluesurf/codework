# Maple's logical and/or operators evaluate left-to-right and short-circuit on decision.
probe_count := 0:

ProbeSideEffect := proc()
    global probe_count;
    probe_count := probe_count + 1;
    return true;
end proc:

SafeDivides := proc(divisor::integer, dividend::integer)
    if divisor <> 0 and irem(dividend, divisor) = 0 then
        return true;
    else
        return false;
    end if;
end proc:

print(SafeDivides(0, 10));        # false (no divide-by-zero)
print(true or ProbeSideEffect()); # true
print(probe_count);               # 0
