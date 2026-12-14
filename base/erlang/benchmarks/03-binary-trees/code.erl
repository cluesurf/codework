solve_trees(Requested) ->
    MinDepth = 4,
    EffectiveMax = max(MinDepth + 2, Requested),
    StretchDepth = EffectiveMax + 1,
    StretchCheck = check_tree(make_tree(StretchDepth)),
    LongLivedTree = make_tree(EffectiveMax),
    DepthRows = collect_depths(MinDepth, EffectiveMax, MinDepth, []),
    LongCheck = check_tree(LongLivedTree),
    {StretchDepth, StretchCheck, DepthRows, EffectiveMax, LongCheck}.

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

collect_depths(Depth, MaxDepth, _MinDepth, Acc) when Depth > MaxDepth ->
    lists:reverse(Acc);
collect_depths(Depth, MaxDepth, MinDepth, Acc) ->
    Iterations = 1 bsl (MaxDepth - Depth + MinDepth),
    Total = sum_iterations(Depth, Iterations, 0),
    collect_depths(Depth + 2, MaxDepth, MinDepth, [{Iterations, Depth, Total} | Acc]).
