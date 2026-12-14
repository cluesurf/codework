-module(constructor_patterns).
-export([area/1, demo/0]).

area({circle, Radius}) ->
    math:pi() * Radius * Radius;
area({rect, Width, Height}) ->
    Width * Height.

demo() ->
    {area({rect, 3, 4}), area({circle, 2})}.
