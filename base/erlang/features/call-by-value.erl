-module(call_by_value).
-export([add_ten_locally/1, demo/0]).

add_ten_locally(Amount) ->
    Updated = Amount + 10,
    Updated.

demo() ->
    Price = 50,
    Result = add_ten_locally(Price),
    {Result, Price}.
