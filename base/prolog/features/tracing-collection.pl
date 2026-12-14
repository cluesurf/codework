build_orphan_cycle :-
    OrphanA = node(orphan_a, OrphanB),
    OrphanB = node(orphan_b, OrphanA),
    cyclic_term(OrphanA).

main :-
    Head = node("head", node("middle", node("tail", nil))),
    build_orphan_cycle,
    % OrphanA <-> OrphanB has no live stack root and is reclaimed by tracing GC.
    garbage_collect,
    Head = node(_, node(_, node(TailValue, nil))),
    TailValue == "tail",
    format('live_tail=~s~n', [TailValue]).
