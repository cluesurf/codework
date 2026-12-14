-module(exceptions).
-export([parse_positive/1, safe_positive/1]).

parse_positive(Text) ->
    Value = list_to_integer(Text),
    case Value > 0 of
        true -> Value;
        false -> throw({non_positive, Value})
    end.

safe_positive(Text) ->
    try
        parse_positive(Text)
    catch
        throw:{non_positive, _} -> 0;
        error:badarg -> 0
    end.
