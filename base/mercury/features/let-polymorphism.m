:- module let_polymorphism.
:- interface.
:- import_module io.

:- func pair_identity = {int, string}.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

:- func identity(T) = T.
identity(Value) = Value.

pair_identity = {identity(42), identity("ok")}.

main(!IO) :-
    {Number, Label} = pair_identity,
    io.format("(%d, %s)\n", [i(Number), s(Label)], !IO).
