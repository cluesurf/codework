-module(work_stealing_task_scheduler).
-export([sum_squares_parallel/1, demo/0]).

sum_squares_parallel(Limit) ->
    Parent = self(),
    Tasks = [
        spawn_monitor(fun() -> Parent ! {done, self(), I * I} end)
        || I <- lists:seq(1, Limit)
    ],
    lists:sum([
        receive
            {done, Pid, Value} ->
                erlang:demonitor(Ref, [flush]),
                Value
        end
        || {Pid, Ref} <- Tasks
    ]).

demo() ->
    {sum_squares_parallel(16), sum_squares_parallel(4)}.
