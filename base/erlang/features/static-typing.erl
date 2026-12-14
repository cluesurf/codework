% Verified statically with Dialyzer: dialyzer static_typing.erl
-module(static_typing).
-export([line_total/2]).

-spec line_total(integer(), integer()) -> integer().
line_total(UnitPrice, Quantity) ->
    UnitPrice * Quantity.
