:- module existential_opening.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module float, int, math, string.

:- typeclass shape(T) where [
    func shape_name(T) = string,
    func shape_area(T) = int
].

:- type circle ---> circle(int).
:- type square ---> square(int).

:- instance shape(circle) where [
    func(shape_name/1) is circle_name,
    func(shape_area/1) is circle_area
].
:- instance shape(square) where [
    func(shape_name/1) is square_name,
    func(shape_area/1) is square_area
].

:- func circle_name(circle) = string.
circle_name(_) = "Circle".
:- func circle_area(circle) = int.
circle_area(circle(Radius)) =
    float.truncate_to_int(math.pi * float(Radius * Radius)).
:- func square_name(square) = string.
square_name(_) = "Square".
:- func square_area(square) = int.
square_area(square(Side)) = Side * Side.

:- type any_shape ---> some [T] (any_shape(T) => shape(T)).

:- func inspect_shape(T) = string <= shape(T).
inspect_shape(Shape) =
    shape_name(Shape) ++ " area=" ++ string.int_to_string(shape_area(Shape)).

:- func open_and_inspect(any_shape) = string.
open_and_inspect(any_shape(Inner)) = inspect_shape(Inner).

main(!IO) :-
    io.write_string(open_and_inspect('new any_shape'(circle(3))) ++ "\n", !IO),
    io.write_string(open_and_inspect('new any_shape'(square(4))) ++ "\n", !IO).
