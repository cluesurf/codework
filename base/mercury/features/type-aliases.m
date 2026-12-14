:- module type_aliases.
:- interface.
:- import_module io.

:- type point2d == {float, float}.

:- func manhattan(point2d) = float.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module float, list, string.

manhattan({X, Y}) = float.abs(X) + float.abs(Y).

main(!IO) :-
    Distance = manhattan({3.0, 4.0}),
    io.format("manhattan = %.1f\n", [f(Distance)], !IO).
