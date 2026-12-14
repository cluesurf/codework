-module(short_circuit_logic).
-export([safe_divides/2, probe_side_effect/1, demo/0]).

safe_divides(Divisor, Dividend) ->
    Divisor =/= 0 andalso (Dividend rem Divisor =:= 0).

probe_side_effect(Counter) ->
    counters:add(Counter, 1, 1),
    true.

demo() ->
    Counter = counters:new(1, []),
    Divides = safe_divides(0, 10),
    Skipped = true orelse probe_side_effect(Counter),
    {Divides, Skipped, counters:get(Counter, 1)}.
