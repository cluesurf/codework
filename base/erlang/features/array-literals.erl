-module(array_literals).
-export([inspect_primes/0]).

inspect_primes() ->
    Primes = [2, 3, 5, 7, 11],
    {length(Primes), hd(Primes), lists:last(Primes)}.
