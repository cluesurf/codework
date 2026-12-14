-module(error_values).
-export([safe_div/2, add_result/2, compute/1]).

safe_div(_Numerator, 0) ->
    {error, div_zero};
safe_div(Numerator, Divisor) ->
    Numerator div Divisor.

add_result({error, _} = Err, _Delta) ->
    Err;
add_result(Value, Delta) ->
    Value + Delta.

compute(Divisor) ->
    add_result(safe_div(10, Divisor), 5).
