-module(dynamic_typing).
-export([inspect/1, dynamic_sequence/0]).

inspect(Slot) when is_integer(Slot) ->
    Slot + 5;
inspect(Slot) when is_list(Slot) ->
    length(Slot).

dynamic_sequence() ->
    [inspect(10), inspect("ten")].
