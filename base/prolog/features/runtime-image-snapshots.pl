:- dynamic session_counter/1.

resume_entry :-
    session_counter(Value),
    format('session_counter = ~d~n', [Value]),
    halt(0).

save_snapshot(Path) :-
    retractall(session_counter(_)),
    assertz(session_counter(42)),
    qsave_program(Path, [goal(resume_entry), stand_alone(true)]).

main :-
    retractall(session_counter(_)),
    assertz(session_counter(42)),
    session_counter(Value),
    Value =:= 42,
    format('ready to snapshot session_counter = ~d~n', [Value]).
