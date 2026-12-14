-module(list_comprehensions).
-export([even_squares/2, demo/0]).

even_squares(Start, Stop) ->
    [N * N || N <- lists:seq(Start, Stop), N rem 2 =:= 0].

demo() ->
    even_squares(1, 10).
