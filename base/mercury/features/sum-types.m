:- module sum_types.
:- interface.
:- import_module io.

:- type shape
    --->    circle(float)
    ;       rectangle(float, float).

:- func area(shape) = float.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module float, list, math, string.

area(circle(Radius)) = math.pi * Radius * Radius.
area(rectangle(Width, Height)) = Width * Height.

main(!IO) :-
    io.format("circle=%.5f rect=%.1f\n",
        [f(area(circle(2.0))), f(area(rectangle(3.0, 4.0)))], !IO).
