% Univ (=..) converts any compound term to and from an ordinary Prolog list.
homoiconic_demo(Operator, Result) :-
    Expression = (2 + 3),
    Expression =.. [Operator | Arguments],
    Transformed =.. ['*' | Arguments],
    Result is Transformed.

main :-
    homoiconic_demo(Operator, Result),
    Operator == '+',
    Result =:= 6,
    format('operator=~w result=~d~n', [Operator, Result]).
