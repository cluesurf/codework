#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

-include("code.erl").

main(_Args) ->
    io:format("~s~n", [greet()]).
