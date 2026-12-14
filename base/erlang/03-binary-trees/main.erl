#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

main(Args) ->
    Requested = case Args of
        [First | _] -> parse_int(First, 14);
        [] -> 14
    end,
    MinDepth = 4,
    EffectiveMax = max(MinDepth + 2, Requested),
    StretchDepth = EffectiveMax + 1,
    StretchCheck = check_tree(make_tree(StretchDepth)),
    io:format("stretch tree of depth ~B\t check: ~B~n", [StretchDepth, StretchCheck]),
    LongLivedTree = make_tree(EffectiveMax),
    run_depths(MinDepth, EffectiveMax, MinDepth),
    LongCheck = check_tree(LongLivedTree),
    io:format("long lived tree of depth ~B\t check: ~B~n", [EffectiveMax, LongCheck]).

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.

make_tree(Depth) when Depth =< 0 ->
    leaf;
make_tree(Depth) ->
    {make_tree(Depth - 1), make_tree(Depth - 1)}.

check_tree(leaf) ->
    1;
check_tree({Left, Right}) ->
    1 + check_tree(Left) + check_tree(Right).

sum_iterations(_Depth, Remaining, Acc) when Remaining =< 0 ->
    Acc;
sum_iterations(Depth, Remaining, Acc) ->
    sum_iterations(Depth, Remaining - 1, Acc + check_tree(make_tree(Depth))).

run_depths(Depth, MaxDepth, _MinDepth) when Depth > MaxDepth ->
    ok;
run_depths(Depth, MaxDepth, MinDepth) ->
    Iterations = 1 bsl (MaxDepth - Depth + MinDepth),
    Total = sum_iterations(Depth, Iterations, 0),
    io:format("~B\t trees of depth ~B\t check: ~B~n", [Iterations, Depth, Total]),
    run_depths(Depth + 2, MaxDepth, MinDepth).
