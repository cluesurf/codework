:- module tagged_unions.
:- interface.
:- import_module io.

:- type shape
    --->    circle(radius :: float)
    ;       rect(width :: float, height :: float).

:- func area(shape) = float.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module float, list, math, string.

area(Shape) = Area :-
    (
        Shape = circle(Radius),
        Area = math.pi * Radius * Radius
    ;
        Shape = rect(Width, Height),
        Area = Width * Height
    ).

main(!IO) :-
    io.format("circle=%.5f rect=%.1f\n",
        [f(area(circle(2.0))), f(area(rect(3.0, 4.0)))], !IO).
