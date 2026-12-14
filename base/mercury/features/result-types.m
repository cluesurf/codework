:- module result_types.
:- interface.
:- import_module io, maybe.

:- func parse_port(string) = maybe_error(int).
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, string.

parse_port(Text) =
    ( if string.to_int(Text, Port) then
        ( if Port >= 1, Port =< 65535 then
            ok(Port)
        else
            error("out of range")
        )
    else
        error("invalid port")
    ).

main(!IO) :-
    io.write_line(parse_port("8080"), !IO),
    io.write_line(parse_port("0"), !IO),
    io.write_line(parse_port("abc"), !IO).
