:- module memory_safety.
:- interface.
:- import_module io.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module array, int, list, string.

:- func sum_slice(array(int)::array_ui) = (int::out) is det.
sum_slice(Arr) = array.foldl(int.plus, Arr, 0).

main(!IO) :-
    array.from_list([2, 4, 6], Items0),
    Total = sum_slice(Items0),
    array.resize(4, 8, Items0, Items1),
    io.format("sum=%d len=%d\n", [i(Total), i(array.size(Items1))], !IO).
