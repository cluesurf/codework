-module(module_signatures).
-compile({nowarn_unused_function, [reset/1]}).
-export_type([t/0]).
-export([zero/0, inc/1, value/1]).

-opaque t() :: non_neg_integer().

-callback zero() -> t().
-callback inc(t()) -> t().
-callback value(t()) -> integer().

zero() ->
    0.

inc(State) ->
    State + 1.

value(State) ->
    State.

% Hidden internal helper omitted from -export.
reset(_State) ->
    0.
