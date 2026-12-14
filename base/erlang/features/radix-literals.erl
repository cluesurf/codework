-module(radix_literals).
-export([check_radices/0]).

check_radices() ->
    Binary = 2#101010,
    Octal = 8#52,
    Hex = 16#2A,
    {Binary, Octal, Hex, Binary =:= Octal andalso Octal =:= Hex}.
