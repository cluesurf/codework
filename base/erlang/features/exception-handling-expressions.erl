-module(exception_handling_expressions).
-export([parse_or_default/2]).

parse_or_default(Text, Fallback) ->
    try
        list_to_integer(Text)
    catch
        error:badarg -> Fallback
    end.
