-module(actors).
-export([start/0, increment/1, get_count/1, demo/0]).

start() ->
    spawn(fun() -> loop(0) end).

loop(Count) ->
    receive
        increment ->
            loop(Count + 1);
        {get_count, From} ->
            From ! {count, Count},
            loop(Count)
    end.

increment(Pid) ->
    Pid ! increment,
    ok.

get_count(Pid) ->
    Pid ! {get_count, self()},
    receive
        {count, Count} -> Count
    end.

demo() ->
    Counter = start(),
    increment(Counter),
    increment(Counter),
    get_count(Counter).
