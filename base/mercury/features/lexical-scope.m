:- module lexical_scope.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

:- func make_add_base = (func(int) = int).
make_add_base = (func(X) = X + Base) :-
    Base = 10.

:- pred call_with_local_base(func(int) = int, int, int).
:- mode call_with_local_base(in, out, out) is det.
call_with_local_base(AddBase, LocalBase, Result) :-
    LocalBase = 100,
    Result = AddBase(5).

main(!IO) :-
    AddBase = make_add_base,
    call_with_local_base(AddBase, LocalBase, Result),
    io.format("local=%d result=%d\n", [i(LocalBase), i(Result)], !IO).
