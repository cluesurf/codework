-module(structured_concurrency).
-export([scoped_sum/0]).

scoped_sum() ->
    Parent = self(),
    Pids = [
        spawn_link(fun() -> Parent ! {res, self(), 2 * 21} end),
        spawn_link(fun() -> Parent ! {res, self(), 1 + 1} end)
    ],
    try
        lists:sum([receive {res, Pid, Val} -> Val end || Pid <- Pids])
    after
        [begin unlink(Pid), exit(Pid, shutdown) end || Pid <- Pids]
    end.
