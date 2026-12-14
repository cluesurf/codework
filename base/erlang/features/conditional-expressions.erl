-module(conditional_expressions).
-export([classify/1]).

classify(Temp) ->
    Tier = if
        Temp >= 30 -> "hot";
        Temp >= 15 -> "mild";
        true -> "cold"
    end,
    Tier.
