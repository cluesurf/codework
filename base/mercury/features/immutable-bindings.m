:- module immutable_bindings.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

main(!IO) :-
    Port = 8080,
    NextPort = Port + 1,
    % Writing `Port = 9090` unifies 8080 with 9090 instead of reassigning,
    % which fails Mercury's determinism check for a det predicate.
    io.format("port=%d next_port=%d\n", [i(Port), i(NextPort)], !IO).
