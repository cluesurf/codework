-module(digit_separators).
-export([check_million/0]).

check_million() ->
    OneMillion = 1_000_000,
    OneMillion =:= 1000000.
