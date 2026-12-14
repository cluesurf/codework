solve_sieve(Limit) when Limit < 2 ->
    {0, 0, 0};
solve_sieve(Limit) ->
    Composites = atomics:new(Limit + 1, [{signed, false}]),
    ok = atomics:put(Composites, 1, 1),
    ok = atomics:put(Composites, 2, 1),
    sieve(Composites, 2, Limit),
    summarize(Composites, 2, Limit, 0, 0, 0).

sieve(_Composites, P, Limit) when P * P > Limit ->
    ok;
sieve(Composites, P, Limit) ->
    case atomics:get(Composites, P + 1) of
        0 -> mark_multiples(Composites, P * P, P, Limit);
        _ -> ok
    end,
    sieve(Composites, P + 1, Limit).

mark_multiples(_Composites, Multiple, _Step, Limit) when Multiple > Limit ->
    ok;
mark_multiples(Composites, Multiple, Step, Limit) ->
    ok = atomics:put(Composites, Multiple + 1, 1),
    mark_multiples(Composites, Multiple + Step, Step, Limit).

summarize(_Composites, Index, Limit, Count, LastPrime, Sum) when Index > Limit ->
    {Count, LastPrime, Sum};
summarize(Composites, Index, Limit, Count, LastPrime, Sum) ->
    case atomics:get(Composites, Index + 1) of
        0 -> summarize(Composites, Index + 1, Limit, Count + 1, Index, Sum + Index);
        _ -> summarize(Composites, Index + 1, Limit, Count, LastPrime, Sum)
    end.
