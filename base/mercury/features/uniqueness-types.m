:- module uniqueness_types.
:- interface.
:- import_module array, io.

:- func update_slot(array(int)::array_di, int::in, int::in) =
    (array(int)::array_uo) is det.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list.

update_slot(Array0, Index, Value) = array.set(Array0, Index, Value).

main(!IO) :-
    Array0 = array([10, 20, 30]),
    Array1 = update_slot(Array0, 1, 99),
    % Reading Array0 here fails compile-time uniqueness checking because
    % array_di consumed Array0 for safe in-place destructive update.
    io.write_line(array.to_list(Array1), !IO).
