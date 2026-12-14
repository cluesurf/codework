-module(symbol_literals).
-export([compare_atoms/0]).

compare_atoms() ->
    Left = ready,
    Right = ready,
    Paused = paused,
    {Left =:= Right, Left =:= Paused}.
