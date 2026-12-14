-module(scope_extrusion_by_closure).
-export([make_adder/1, demo/0]).

make_adder(Offset) ->
    fun(Value) -> Value + Offset end.

demo() ->
    AddSeven = make_adder(7),
    AddTen = make_adder(10),
    {AddSeven(5), AddTen(5)}.
