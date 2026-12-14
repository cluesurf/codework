:- module immutability_default.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

% Plain variables are immutable; explicit module mutables allow controlled state.
:- mutable(counter, int, 0, ground, [untrailed, attach_to_io_state]).

:- pred increment_counter(io::di, io::uo) is det.
increment_counter(!IO) :-
    get_counter(Current, !IO),
    set_counter(Current + 1, !IO).

main(!IO) :-
    Base = 10,
    Next = Base + 5,
    increment_counter(!IO),
    increment_counter(!IO),
    get_counter(Count, !IO),
    io.format("base=%d next=%d count=%d\n", [i(Base), i(Next), i(Count)], !IO).
