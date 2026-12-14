-module(per_process_isolated_heaps).
-export([demo/0]).

demo() ->
    Parent = self(),
    WorkerB = spawn(fun() ->
        receive
            {data, Copy} -> Parent ! {received, Copy}
        end
    end),
    _WorkerA = spawn(fun() ->
        Local = [1, 2, 3],
        WorkerB ! {data, Local},
        erlang:garbage_collect(self())
    end),
    receive
        {received, List} -> List
    end.
