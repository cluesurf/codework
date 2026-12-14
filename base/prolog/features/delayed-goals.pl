main :-
    freeze(Good, Good > 10),
    var(Good),
    Good = 15,
    (   freeze(Bad, Bad > 10),
        Bad = 5
    ->  LowOutcome = succeeded
    ;   LowOutcome = failed
    ),
    Good =:= 15,
    LowOutcome == failed,
    format('good=~d low=~w~n', [Good, LowOutcome]).
