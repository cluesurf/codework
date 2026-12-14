:- module first_class_functions.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

:- func add_one(int) = int.
add_one(X) = X + 1.

:- func square(int) = int.
square(X) = X * X.

:- func apply_all(list(func(int) = int), int) = int.
apply_all([], Value) = Value.
apply_all([Operation | Rest], Value) = apply_all(Rest, Operation(Value)).

main(!IO) :-
    Operations = [add_one, square],
    io.format("apply_all([add_one, square], 3) = %d\n",
        [i(apply_all(Operations, 3))], !IO).
