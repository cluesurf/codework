worker :-
    thread_get_message(("first", V1)),
    thread_get_message(("second", V2)),
    thread_get_message(("third", V3)),
    thread_exit([V1, V2, V3]).

drain_mailbox(Values) :-
    thread_create(worker, WorkerId, []),
    thread_send_message(WorkerId, ("first", 1)),
    thread_send_message(WorkerId, ("second", 2)),
    thread_send_message(WorkerId, ("third", 3)),
    thread_join(WorkerId, exited(Values)).

main :-
    drain_mailbox(Values),
    Values == [1, 2, 3],
    writeln(Values).
