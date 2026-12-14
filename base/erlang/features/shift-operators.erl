-module(shift_operators).
-export([demo/0]).

demo() ->
    Left = 3 bsl 2,
    ArithRight = -16 bsr 2,
    LogicalRight32 = (-16 band 16#FFFFFFFF) bsr 2,
    {Left, ArithRight, LogicalRight32}.
