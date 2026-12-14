-module(first_class_functions).
-export([add_one/1, square/1, apply_all/2, demo/0]).

add_one(X) ->
    X + 1.

square(X) ->
    X * X.

apply_all(Funs, Initial) ->
    lists:foldl(fun(Fn, Acc) -> Fn(Acc) end, Initial, Funs).

demo() ->
    apply_all([fun add_one/1, fun square/1], 3).
