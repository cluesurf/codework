-module(process_monitors).
-export([observe_worker_exit/0]).

observe_worker_exit() ->
    {WorkerPid, Ref} = spawn_monitor(fun() -> exit("done") end),
    receive
        {'DOWN', Ref, process, WorkerPid, Reason} -> Reason
    end.
