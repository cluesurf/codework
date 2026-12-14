-module(lightweight_processes).
-export([sum_spawned_products/0]).

sum_spawned_products() ->
    Parent = self(),
    spawn(fun() -> Parent ! {first, 6 * 7} end),
    spawn(fun() -> Parent ! {second, 3 * 5} end),
    First = receive {first, A} -> A end,
    Second = receive {second, B} -> B end,
    First + Second.
