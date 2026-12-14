-module(higher_order_functions).
-export([apply_twice/2, demo/0]).

apply_twice(Fn, Value) ->
    Fn(Fn(Value)).

demo() ->
    {
        apply_twice(fun(X) -> X + 3 end, 4),
        apply_twice(fun(X) -> X * 2 end, 3)
    }.
