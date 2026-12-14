:- module output_parameters.
:- interface.
:- import_module bool, io.

:- pred try_parse_port(string::in, int::out, bool::out) is det.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module string.

try_parse_port(Text, Port, Success) :-
    ( if string.to_int(Text, Parsed) then
        Port = Parsed,
        Success = yes
    else
        Port = 0,
        Success = no
    ).

main(!IO) :-
    try_parse_port("8080", FirstPort, FirstOk),
    try_parse_port("abc", SecondPort, SecondOk),
    io.write_line({FirstOk, FirstPort}, !IO),
    io.write_line({SecondOk, SecondPort}, !IO).
