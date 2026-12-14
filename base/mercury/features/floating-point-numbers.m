:- module floating_point_numbers.
:- interface.
:- import_module io.

:- func circle_area(float) = float.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module bool, float, list, string.

circle_area(Radius) = 3.141592653589793 * Radius * Radius.

main(!IO) :-
    Area = circle_area(2.5),
    Infinity = float.unchecked_quotient(1.0, 0.0),
    NotANumber = float.unchecked_quotient(0.0, 0.0),
    IsInf = ( if float.is_inf(Infinity) then yes else no ),
    IsNan = ( if float.is_nan(NotANumber) then yes else no ),
    io.format("area=%.15f\n", [f(Area)], !IO),
    io.write_line({IsInf, IsNan}, !IO).
