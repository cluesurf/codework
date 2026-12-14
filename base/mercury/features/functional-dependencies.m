:- module functional_dependencies.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

:- typeclass collection(C, E) <= (C -> E) where [
    func first_element(C) = E
].

:- type int_list ---> int_list(list(int)).

:- instance collection(int_list, int) where [
    func(first_element/1) is first_int
].

:- func first_int(int_list) = int.
first_int(int_list([])) = 0.
first_int(int_list([Head | _])) = Head.

main(!IO) :-
    % Functional dependency (C -> E) resolves E = int directly from int_list.
    First = first_element(int_list([8, 9])),
    io.format("first_element = %d\n", [i(First)], !IO).
