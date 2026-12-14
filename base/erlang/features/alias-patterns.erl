-module(alias_patterns).
-export([inspect/1, demo/0]).

inspect({X, Y} = Whole) ->
    {X + Y, Whole}.

demo() ->
    {inspect({3, 7}), inspect({0, 5})}.
