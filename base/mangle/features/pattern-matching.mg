score(100).
score(88).
score(65).
score(42).

classify_score(100, "perfect").
classify_score(S, "strong") :- score(S), :ge(S, 80), :lt(S, 100).
classify_score(S, "passing") :- score(S), :ge(S, 60), :lt(S, 80).
classify_score(S, "retry") :- score(S), :lt(S, 60).
