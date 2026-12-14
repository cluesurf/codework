% Start the Erlang shell (`erl`) and evaluate expressions interactively:
% 1> X = 21.
% 21
% 2> X * 2.
% 42
-module(interactive_repl).
-export([demo/0]).

demo() ->
    X = 21,
    X * 2.
