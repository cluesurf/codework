-module(expression_oriented_grammar).
-export([parity/1]).

parity(N) ->
    Label = case N rem 2 of
        0 -> "even";
        _ -> "odd"
    end,
    Label.
