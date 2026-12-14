-module(immutability_default).
-export([demo/0]).

demo() ->
    Base = 10,
    Next = Base + 5,
    Counter = counters:new(1, []),
    counters:add(Counter, 1, 1),
    counters:add(Counter, 1, 1),
    Count = counters:get(Counter, 1),
    {Base, Next, Count}.
