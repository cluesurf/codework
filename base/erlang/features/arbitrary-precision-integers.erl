-module(arbitrary_precision_integers).
-export([pow/2, factorial/1, demo/0]).

pow(_Base, 0) ->
    1;
pow(Base, Exp) when Exp > 0 ->
    Base * pow(Base, Exp - 1).

factorial(0) ->
    1;
factorial(N) when N > 0 ->
    N * factorial(N - 1).

demo() ->
    {pow(2, 100), factorial(30)}.
