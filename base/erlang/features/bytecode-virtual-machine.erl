% Compile to portable BEAM bytecode (.beam) and execute on the BEAM VM:
% erlc bytecode_virtual_machine.erl
% erl -noshell -s bytecode_virtual_machine hello -s init stop
-module(bytecode_virtual_machine).
-export([hello/0]).

hello() ->
    io:format("Hello, Ada!~n").
