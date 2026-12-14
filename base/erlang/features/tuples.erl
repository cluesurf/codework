-module(tuples).
-export([pair_info/0]).

pair_info() ->
    Pair = {"Ada", 1843},
    First = element(1, Pair),
    Second = element(2, Pair),
    {First, Second}.
