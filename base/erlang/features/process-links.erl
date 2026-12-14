-module(process_links).
-export([trap_linked_crash/0]).

trap_linked_crash() ->
    process_flag(trap_exit, true),
    ChildPid = spawn_link(fun() -> exit("boom") end),
    receive
        {'EXIT', ChildPid, Reason} -> Reason
    end.
