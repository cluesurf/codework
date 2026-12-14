-module(for_comprehensions).
-export([even_sum_pairs/2, demo/0]).

even_sum_pairs(Xs, Ys) ->
    [{X, Y} || X <- Xs, Y <- Ys, (X + Y) rem 2 =:= 0].

demo() ->
    even_sum_pairs([1, 2, 3], [10, 20]).
