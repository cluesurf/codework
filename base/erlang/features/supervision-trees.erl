-module(supervision_trees).
-behaviour(supervisor).
-export([init/1, start_worker/0, crash_and_recover_worker/0]).

init([]) ->
    SupFlags = #{strategy => one_for_one, intensity => 3, period => 5},
    Child = #{
        id => counter_worker,
        start => {?MODULE, start_worker, []},
        restart => permanent,
        type => worker
    },
    {ok, {SupFlags, [Child]}}.

start_worker() ->
    {ok, spawn_link(fun() -> worker_loop(0) end)}.

worker_loop(State) ->
    receive
        {get, From} -> From ! {state, State}, worker_loop(State);
        crash -> exit(boom)
    end.

crash_and_recover_worker() ->
    {ok, Sup} = supervisor:start_link(?MODULE, []),
    [{counter_worker, OldPid, worker, _}] = supervisor:which_children(Sup),
    Ref = monitor(process, OldPid),
    OldPid ! crash,
    receive {'DOWN', Ref, process, OldPid, _} -> ok end,
    [{counter_worker, NewPid, worker, _}] = supervisor:which_children(Sup),
    NewPid ! {get, self()},
    State = receive {state, S} -> S end,
    #{restarted => NewPid =/= OldPid, state => State}.
