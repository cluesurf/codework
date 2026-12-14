% BeamAsm compiles loaded BEAM bytecode directly to native machine code.
-module(just_in_time_compilation).
-export([sum_step/1, demo/0]).

sum_step(N) ->
    sum_step(N, 0).

sum_step(0, Acc) ->
    Acc;
sum_step(N, Acc) when N > 0 ->
    sum_step(N - 1, Acc + N).

demo() ->
    {sum_step(100_000), erlang:system_info(emu_flavor)}.
