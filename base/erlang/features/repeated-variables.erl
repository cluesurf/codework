-module(repeated_variables).
-export([same_pair/1, demo/0]).

same_pair({X, X}) ->
    true;
same_pair({_X, _Y}) ->
    false.

demo() ->
    {same_pair({7, 7}), same_pair({7, 8})}.
