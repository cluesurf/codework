% Erlang Language Platform (elp) and erlang_ls provide hover signatures
% (`greet(string()) -> string()`) and go-to-definition over LSP.
-module(language_server).
-export([greet/1, demo/0]).

-spec greet(string()) -> string().
greet(Name) ->
    "Hello, " ++ Name ++ "!".

demo() ->
    greet("Ada").
