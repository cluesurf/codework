check_immutable(NextPort, ReassignStatus) :-
    Port = 8080,
    NextPort is Port + 1,
    (   Port = 9090
    ->  ReassignStatus = overwritten
    ;   ReassignStatus = rejected
    ).

main :-
    check_immutable(NextPort, Status),
    NextPort =:= 8081,
    Status == rejected,
    format('next_port=~d reassign=~w~n', [NextPort, Status]).
