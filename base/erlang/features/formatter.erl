% Format in place with erlfmt (rebar3_format / erlfmt):
% rebar3 fmt --write formatter.erl
-module(formatter).
-export([greet/1, demo/0]).

greet(Name) ->
    "Hello, " ++ Name ++ "!".

demo() ->
    io:format("~s~n", [greet("Ada")]).
