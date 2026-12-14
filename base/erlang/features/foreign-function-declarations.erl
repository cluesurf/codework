-module(foreign_function_declarations).
-export([c_abs/1, demo/0]).
-nifs([c_abs/1]).
-on_load(init/0).

init() ->
    erlang:load_nif("./c_abs_nif", 0).

% Bound to libc abs(int) in the compiled c_abs_nif shared library.
c_abs(_Value) ->
    erlang:nif_error(nif_library_not_loaded).

demo() ->
    {c_abs(-42), c_abs(17)}.
