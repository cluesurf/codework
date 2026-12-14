:- object(eval_demo).

    :- public([evaluate/2, demo/1]).

    evaluate(Source, Result) :-
        read_term_from_atom(Source, Expr, []),
        Result is Expr.

    demo(Result) :-
        evaluate('6 * 7', Result).

:- end_object.
