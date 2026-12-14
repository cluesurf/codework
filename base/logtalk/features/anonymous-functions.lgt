:- object(closures).

    :- public([make_adder/2, demo/1]).

    make_adder(Step, {Step}/[X, Y]>>(Y is X + Step)).

    demo(Result) :-
        make_adder(5, AddFive),
        call(AddFive, 7, Result).

:- end_object.
