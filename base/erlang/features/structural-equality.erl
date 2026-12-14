-module(structural_equality).
-export([make_node/2, compare_nodes/0]).

make_node(Label, Children) ->
    {node, Label, Children}.

compare_nodes() ->
    Left = make_node("a", [1, 2]),
    Right = make_node("a", [1, 2]),
    Other = make_node("a", [1, 3]),
    {Left =:= Right, Left =:= Other}.
