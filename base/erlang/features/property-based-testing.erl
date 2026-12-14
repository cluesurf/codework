% Run 100 generated trials with automatic shrinking via PropEr:
% rebar3 proper -n 100
-module(property_based_testing).
-include_lib("proper/include/proper.hrl").
-export([prop_reverse_involutive/0, check/0]).

prop_reverse_involutive() ->
    ?FORALL(Xs, list(integer()),
        lists:reverse(lists:reverse(Xs)) =:= Xs).

check() ->
    proper:quickcheck(prop_reverse_involutive(), [{numtests, 100}]).
