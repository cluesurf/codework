-module(lexical_scope).
-export([make_add_base/0, demo/0]).

make_add_base() ->
    Base = 10,
    fun(X) -> X + Base end.

demo() ->
    AddBase = make_add_base(),
    Base = 100,
    _ = Base,
    AddBase(5).
