-module(parameter_destructuring).
-export([manhattan/1, demo/0]).

manhattan(#{x := X, y := Y}) ->
    abs(X) + abs(Y).

demo() ->
    {manhattan(#{x => -3, y => 4}), manhattan(#{x => 0, y => 5})}.
