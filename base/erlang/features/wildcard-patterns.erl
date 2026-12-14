-module(wildcard_patterns).
-export([middle/1, demo/0]).

middle({_, Y, _}) ->
    Y.

demo() ->
    {middle({1, 42, 9}), middle({"a", "b", "c"})}.
