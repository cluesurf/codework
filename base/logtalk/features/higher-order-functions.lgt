:- object(higher_order).

    :- public([apply_twice/3, demo/1]).
    :- meta_predicate(apply_twice(2, *, *)).

    apply_twice(Closure, Value, Result) :-
        call(Closure, Value, Middle),
        call(Closure, Middle, Result).

    demo(Result) :-
        apply_twice([X, Y]>>(Y is X + 3), 4, Result).

:- end_object.
