-module(integrated_profiler_and_tracer).
-export([fib/1, profile_run/0]).

fib(0) ->
    0;
fib(1) ->
    1;
fib(N) when N > 1 ->
    fib(N - 1) + fib(N - 2).

profile_run() ->
    {ok, _Pid} = eprof:start(),
    {ok, Result} = eprof:profile(fun() -> fib(30) end),
    ok = eprof:analyze(total),
    stopped = eprof:stop(),
    Result.
