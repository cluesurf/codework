#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

main(Args) ->
    Limit = case Args of
        [First | _] -> parse_int(First, 1000000);
        [] -> 1000000
    end,
    case Limit < 2 of
        true ->
            io:format("0 0 0~n");
        false ->
            Composites = atomics:new(Limit + 1, [{signed, false}]),
            ok = atomics:put(Composites, 1, 1),
            ok = atomics:put(Composites, 2, 1),
            sieve(Composites, 2, Limit),
            {Count, LastPrime, Sum} = summarize(Composites, 2, Limit, 0, 0, 0),
            io:format("~B ~B ~B~n", [Count, LastPrime, Sum])
    end.

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.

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
