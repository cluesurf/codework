:- object(grading).

    :- public(classify_score/2).

    classify_score(100, perfect) :- !.
    classify_score(Score, strong) :- Score >= 80, Score =< 99, !.
    classify_score(Score, passing) :- Score >= 60, Score =< 79, !.
    classify_score(_, retry).

:- end_object.
