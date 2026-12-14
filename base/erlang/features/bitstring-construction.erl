-module(bitstring_construction).
-export([pack/3, inspect_header/0]).

pack(Version, Flags, Length) ->
    <<Version:4, Flags:4, Length:8>>.

inspect_header() ->
    Header = pack(6, 3, 42),
    {binary_to_list(Header), bit_size(Header)}.
