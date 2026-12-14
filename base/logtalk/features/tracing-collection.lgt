:- object(gc_demo).

    :- public(run/1).

    run(Head) :-
        Head = node(head, node(middle, node(tail, nil))),
        OrphanA = node(orphan_a, OrphanB),
        OrphanB = node(orphan_b, OrphanA),
        garbage_collect,
        Head = node(head, _).

:- end_object.
