-module(anonymous_functions).
-export([make_adder/1, demo/0]).

make_adder(Step) ->
    fun(Value) -> Value + Step end.

demo() ->
    AddFive = make_adder(5),
    AddTen = make_adder(10),
    {AddFive(7), AddTen(3)}.
