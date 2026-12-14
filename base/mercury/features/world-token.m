:- module world_token.
:- interface.
:- import_module io.

:- pred greet_world(io::di, io::uo) is det.
:- pred main(io::di, io::uo) is det.

:- implementation.

% Explicit linear threading of the unique World token (io::di -> io::uo).
greet_world(World0, World1) :-
    io.write_string("hello\n", World0, World1).

main(World0, World1) :-
    greet_world(World0, World1).
