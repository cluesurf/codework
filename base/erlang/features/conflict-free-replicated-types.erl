-module(conflict_free_replicated_types).
-export([new/0, increment/3, merge/2, value/1, demo/0]).

new() ->
    #{}.

increment(Replica, NodeId, Delta) when Delta >= 0 ->
    maps:update_with(NodeId, fun(Current) -> Current + Delta end, Delta, Replica).

merge(Left, Right) ->
    maps:merge_with(fun(_NodeId, First, Second) -> max(First, Second) end, Left, Right).

value(Replica) ->
    lists:sum(maps:values(Replica)).

demo() ->
    NodeA = increment(new(), node_a, 3),
    NodeB = increment(new(), node_b, 4),
    MergedAB = merge(NodeA, NodeB),
    MergedBA = merge(NodeB, NodeA),
    Idempotent = merge(MergedAB, NodeA),
    {value(MergedAB), value(MergedBA), value(Idempotent)}.
