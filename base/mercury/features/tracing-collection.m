:- module tracing_collection.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module gc, maybe, string.

:- type node
    --->    node(string, maybe(node)).

:- func make_orphan = node.
make_orphan = node("orphanA", yes(node("orphanB", no))).

:- func tail_label(node) = string.
tail_label(node(Label, no)) = Label.
tail_label(node(_, yes(Next))) = tail_label(Next).

main(!IO) :-
    Chain = node("head", yes(node("middle", yes(node("tail", no))))),
    _Orphan = make_orphan,
    % Triggers Mercury's tracing collector (Boehm GC on C grades); reachable
    % roots like Chain survive while unreachable allocations are reclaimed.
    gc.garbage_collect(!IO),
    io.write_string("surviving tail: " ++ tail_label(Chain) ++ "\n", !IO).
