-module(sum_types).
-export([area/1, demo/0]).

-type shape() :: {circle, float()} | {rectangle, float(), float()}.

-spec area(shape()) -> float().
area({circle, Radius}) ->
    math:pi() * Radius * Radius;
area({rectangle, Width, Height}) ->
    Width * Height.

demo() ->
    {area({circle, 2.0}), area({rectangle, 3.0, 4.0})}.
