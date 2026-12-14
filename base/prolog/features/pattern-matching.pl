classify_score(100, "perfect") :- !.
classify_score(Score, "strong") :- Score >= 80, Score =< 99, !.
classify_score(Score, "passing") :- Score >= 60, Score =< 79, !.
classify_score(_, "retry").

main :-
    classify_score(100, R1),
    classify_score(88, R2),
    classify_score(65, R3),
    classify_score(42, R4),
    R1 == "perfect",
    R2 == "strong",
    R3 == "passing",
    R4 == "retry",
    format('~s ~s ~s ~s~n', [R1, R2, R3, R4]).
