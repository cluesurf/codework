:- module unique_modes.
:- interface.
:- import_module array, io.

:- pred update_slot(array(int)::array_di, array(int)::array_uo) is det.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list.

update_slot(Array0, ArrayOut) :-
    array.set(0, 99, Array0, ArrayOut).

main(!IO) :-
    Array0 = array([1, 2]),
    update_slot(Array0, ArrayOut),
    % Reusing Array0 after update_slot triggers a compile-time uniqueness error.
    io.write_line(array.to_list(ArrayOut), !IO).
