-module(destructuring).
-export([unpack/0]).

-record(point, {x, y}).

unpack() ->
    {#point{x = X, y = Y}, {Name, Score}} = {#point{x = 3, y = 4}, {"Ada", 42}},
    {X, Y, Name, Score}.
