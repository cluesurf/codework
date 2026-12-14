:- module constructor_patterns.
:- interface.
:- import_module io.

:- type shape
    --->    circle(float)
    ;       rect(float, float).

:- func area(shape) = float.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module float, list, math, string.

area(circle(Radius)) = math.pi * Radius * Radius.
area(rect(Width, Height)) = Width * Height.

main(!IO) :-
    io.format("rect=%.1f circle=%.3f\n",
        [f(area(rect(3.0, 4.0))), f(area(circle(2.0)))], !IO).
