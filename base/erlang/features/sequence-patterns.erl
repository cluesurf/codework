-module(sequence_patterns).
-export([ends_sum/1, demo/0]).

ends_sum([]) ->
    0;
ends_sum([Only]) ->
    Only;
ends_sum([First | Rest]) ->
    First + lists:last(Rest).

demo() ->
    {ends_sum([10, 20, 30, 5]), ends_sum([9]), ends_sum([])}.
