#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

-include("code.erl").

main(Args) ->
    Limit = case Args of
        [First | _] -> parse_int(First, 1000000);
        [] -> 1000000
    end,
    {Count, LastPrime, Sum} = solve_sieve(Limit),
    io:format("~B ~B ~B~n", [Count, LastPrime, Sum]).

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.
