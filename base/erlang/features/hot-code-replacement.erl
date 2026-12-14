-module(hot_code_replacement).
-export([start/1, loop/1, add/1, upgrade/1]).

start(InitialCount) ->
    spawn(?MODULE, loop, [InitialCount]).

loop(Count) ->
    receive
        {add, From} ->
            Next = Count + step(),
            From ! {count, Next},
            loop(Next);
        upgrade ->
            % Fully-qualified call enters the newly loaded module version
            % while preserving Count across the code swap.
            ?MODULE:loop(Count)
    end.

% Version 1 returns 1; reload version 2 returning 10 via code:load_file/1.
step() ->
    10.

add(Pid) ->
    Pid ! {add, self()},
    receive {count, Value} -> Value end.

upgrade(Pid) ->
    _ = code:purge(?MODULE),
    {module, ?MODULE} = code:load_file(?MODULE),
    Pid ! upgrade,
    ok.
