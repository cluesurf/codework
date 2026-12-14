#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

-include("code.erl").

main(Args) ->
    Requested = case Args of
        [First | _] -> parse_int(First, 14);
        [] -> 14
    end,
    {StretchDepth, StretchCheck, DepthRows, EffectiveMax, LongCheck} = solve_trees(Requested),
    io:format("stretch tree of depth ~B\t check: ~B~n", [StretchDepth, StretchCheck]),
    lists:foreach(
        fun({Iterations, Depth, Total}) ->
            io:format("~B\t trees of depth ~B\t check: ~B~n", [Iterations, Depth, Total])
        end,
        DepthRows
    ),
    io:format("long lived tree of depth ~B\t check: ~B~n", [EffectiveMax, LongCheck]).

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.
