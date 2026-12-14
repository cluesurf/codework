-module(selective_receive).
-export([receive_high_then_low/0]).

receive_high_then_low() ->
    self() ! {"low", 1},
    self() ! {"high", 9},
    High = receive
        {"high", HighValue} -> HighValue
    end,
    Low = receive
        {"low", LowValue} -> LowValue
    end,
    [High, Low].
