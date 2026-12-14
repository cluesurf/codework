-module(proper_tail_recursion).
-export([sum_to/2, demo/0]).

sum_to(0, Acc) ->
    Acc;
sum_to(N, Acc) when N > 0 ->
    sum_to(N - 1, Acc + N).

demo() ->
    sum_to(100_000, 0).
