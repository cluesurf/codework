-module(blank_discard_identifier).
-export([second_value/1, demo/0]).

second_value({_, Second}) ->
    Second.

demo() ->
    {second_value({10, 42}), second_value({"skip", "keep"})}.
