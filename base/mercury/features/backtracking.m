:- module backtracking.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module solutions.

:- type color
    --->    red
    ;       green
    ;       blue.

:- pred color(color::out) is multi.
color(red).
color(green).
color(blue).

:- pred allowed(color::in) is semidet.
allowed(blue).

:- pred matching_color(color::out) is nondet.
matching_color(Color) :-
    color(Color),
    allowed(Color).

main(!IO) :-
    solutions(matching_color, Matches),
    io.write_line(Matches, !IO).
