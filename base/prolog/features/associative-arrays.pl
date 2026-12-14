lookup_updated_score(Name, Score) :-
    Scores0 = scores{ada: 95, lin: 88, sam: 91},
    Scores1 = Scores0.put(lin, 92),
    atom_string(Key, Name),
    Score = Scores1.get(Key).

main :-
    lookup_updated_score("lin", LinScore),
    lookup_updated_score("ada", AdaScore),
    LinScore =:= 92,
    AdaScore =:= 95,
    format('lin=~d ada=~d~n', [LinScore, AdaScore]).
