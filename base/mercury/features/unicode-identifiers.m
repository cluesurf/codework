:- module unicode_identifiers.
:- interface.
:- import_module io.

:- func circle_area(float) = float.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module float, list, string.

% Mercury lexes UTF-8 identifiers directly inside single-quoted names.
:- func 'π' = float.
'π' = 3.14159.

:- func 'δ'(float) = float.
'δ'(Radius) = Radius * Radius.

circle_area(Radius) = 'π' * 'δ'(Radius).

main(!IO) :-
    io.format("circle_area(2) = %.5f\n", [f(circle_area(2.0))], !IO),
    io.format("circle_area(1) = %.5f\n", [f(circle_area(1.0))], !IO).
