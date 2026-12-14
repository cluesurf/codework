single_assignment_demo(Answer, ConflictOutcome) :-
    Answer = 42,
    Answer = 42,
    (   Answer = 99
    ->  ConflictOutcome = overwritten
    ;   ConflictOutcome = rejected
    ).

main :-
    single_assignment_demo(Answer, Outcome),
    Answer =:= 42,
    Outcome == rejected,
    format('answer=~d conflict=~w~n', [Answer, Outcome]).
