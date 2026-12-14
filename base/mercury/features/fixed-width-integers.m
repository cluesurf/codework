:- module fixed_width_integers.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int8, int64, list, string, uint16.

:- func bytes_int8(int8) = int.
bytes_int8(_) = 1.

:- func bytes_uint16(uint16) = int.
bytes_uint16(_) = 2.

:- func bytes_int64(int64) = int.
bytes_int64(_) = 8.

main(!IO) :-
    Small = 127i8,
    Port = 65535u16,
    Counter = 1000000000000i64,
    ( if Small = int8.max_int8, Port = uint16.max_uint16, Counter =< int64.max_int64 then
        io.format("int8=%d (%dB) uint16=%u (%dB) int64=%d (%dB)\n",
            [i8(Small), i(bytes_int8(Small)),
             u16(Port), i(bytes_uint16(Port)),
             i64(Counter), i(bytes_int64(Counter))], !IO)
    else
        io.write_string("unexpected bounds\n", !IO)
    ).
