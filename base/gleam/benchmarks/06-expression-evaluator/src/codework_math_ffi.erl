-module(codework_math_ffi).
-export([add/2, subtract/2, multiply/2, divide/2, power/2, int_to_float/1]).

add(A, B) ->
    try
        {ok, A + B}
    catch
        error:badarith -> {error, nil};
        error:badarg -> {error, nil}
    end.

subtract(A, B) ->
    try
        {ok, A - B}
    catch
        error:badarith -> {error, nil};
        error:badarg -> {error, nil}
    end.

multiply(A, B) ->
    try
        {ok, A * B}
    catch
        error:badarith -> {error, nil};
        error:badarg -> {error, nil}
    end.

divide(_A, B) when B == 0.0 ->
    {error, nil};
divide(A, B) ->
    try
        {ok, A / B}
    catch
        error:badarith -> {error, nil};
        error:badarg -> {error, nil}
    end.

power(A, B) ->
    try
        {ok, math:pow(A, B)}
    catch
        error:badarith -> {error, nil};
        error:badarg -> {error, nil}
    end.

int_to_float(N) ->
    try
        {ok, float(N)}
    catch
        error:badarith -> {error, nil};
        error:badarg -> {error, nil}
    end.
