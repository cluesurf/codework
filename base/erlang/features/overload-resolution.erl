-module(overload_resolution).
-export([describe/1, describe/2, demo/0]).

describe(Value) when is_integer(Value) ->
    "int: " ++ integer_to_list(Value);
describe(Value) when is_list(Value) ->
    "text: " ++ Value.

describe(First, Second) when is_integer(First), is_integer(Second) ->
    "pair: " ++ integer_to_list(First + Second).

demo() ->
    {describe(42), describe("hi"), describe(3, 4)}.
