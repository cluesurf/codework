-module(bitstring_matching).
-export([decode/1, demo/0]).

decode(<<Version:4, Flags:4, Len:8, Payload:8>>) ->
    {Version, Flags, Len, Payload}.

demo() ->
    {
        decode(<<16#63, 16#01, 16#FF>>),
        decode(<<16#40, 16#02, 16#0A>>)
    }.
