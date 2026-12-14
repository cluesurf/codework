PrimeSieveSummary := proc(limit::nonnegint)
    local is_prime, p, m, n, count, last_prime, total_sum;
    if limit < 2 then
        return [0, 0, 0];
    end if;

    is_prime := Array(0..limit, 1, datatype=integer[1]);
    is_prime[0] := 0;
    is_prime[1] := 0;

    p := 2;
    while p * p <= limit do
        if is_prime[p] = 1 then
            m := p * p;
            while m <= limit do
                is_prime[m] := 0;
                m := m + p;
            end do;
        end if;
        p := p + 1;
    end do;

    count := 0;
    last_prime := 0;
    total_sum := 0;
    for n from 2 to limit do
        if is_prime[n] = 1 then
            count := count + 1;
            last_prime := n;
            total_sum := total_sum + n;
        end if;
    end do;

    return [count, last_prime, total_sum];
end proc:
