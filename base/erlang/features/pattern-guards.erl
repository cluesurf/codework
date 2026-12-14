-module(pattern_guards).
-export([compare_pair/2]).

compare_pair(X, Y) ->
    case {X, Y} of
        {A, B} when A == B -> "equal";
        {A, B} when A > B -> "greater";
        {A, B} when A < B -> "less"
    end.
