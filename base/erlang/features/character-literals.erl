-module(character_literals).
-export([code_points/0]).

code_points() ->
    Letter = $A,
    Omega = $\x{03A9},
    {Letter, Omega}.
