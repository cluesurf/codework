:- module threads.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is cc_multi.

:- implementation.
:- import_module int, list, string, thread, thread.mvar.

:- pred sum_worker(list(int)::in, mvar(int)::in, io::di, io::uo) is det.
sum_worker(Numbers, Slot, !IO) :-
    Total = list.foldl(int.plus, Numbers, 0),
    mvar.put(Slot, Total, !IO).

main(!IO) :-
    mvar.init(SlotA, !IO),
    mvar.init(SlotB, !IO),
    thread.spawn(sum_worker([1, 2, 3], SlotA), !IO),
    thread.spawn(sum_worker([4, 5, 6], SlotB), !IO),
    mvar.take(SlotA, PartialA, !IO),
    mvar.take(SlotB, PartialB, !IO),
    io.format("total = %d\n", [i(PartialA + PartialB)], !IO).
