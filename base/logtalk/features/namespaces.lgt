:- object(csv).
    :- public(format/2).
    format(X, Out) :- atomic_list_concat([X, ','], Out).
:- end_object.

:- object(tsv).
    :- public(format/2).
    format(X, Out) :- atomic_list_concat([X, '\t'], Out).
:- end_object.

:- object(main).
    :- public(run/2).
    run(CsvOut, TsvOut) :-
        csv::format(ada, CsvOut),
        tsv::format(ada, TsvOut).
:- end_object.
