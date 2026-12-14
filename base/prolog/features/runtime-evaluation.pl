eval_expression(Source, Result) :-
    term_string(Term, Source),
    Result is Term.

main :-
    eval_expression("6 * 7", First),
    eval_expression("10 + 5 * 2", Second),
    First =:= 42,
    Second =:= 20,
    format('~d ~d~n', [First, Second]).
