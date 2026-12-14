-module(endianness_aware_types).
-export([encode_header/1, decode_header/1, raw_bytes/1, demo/0]).

-record(network_header, {
    port :: 0..65535
}).

encode_header(#network_header{port = Port}) ->
    <<Port:16/big-unsigned-integer>>.

decode_header(<<Port:16/big-unsigned-integer>>) ->
    #network_header{port = Port}.

raw_bytes(<<Byte0:8/unsigned, Byte1:8/unsigned>>) ->
    [Byte0, Byte1].

demo() ->
    Header = #network_header{port = 16#1F90},
    Packet = encode_header(Header),
    Bytes = raw_bytes(Packet),
    Decoded = decode_header(Packet),
    {Bytes, Decoded#network_header.port}.
