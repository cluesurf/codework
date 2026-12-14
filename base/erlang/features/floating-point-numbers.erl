-module(floating_point_numbers).
-export([circle_area/1, safe_divide/2, demo/0]).

circle_area(Radius) ->
    3.141592653589793 * Radius * Radius.

% Erlang enforces finite IEEE-754 doubles, raising badarith for Inf or NaN.
safe_divide(A, B) ->
    try
        {ok, A / B}
    catch
        error:badarith -> {error, badarith}
    end.

demo() ->
    {circle_area(2.5), safe_divide(1.0, 0.0), safe_divide(0.0, 0.0)}.
