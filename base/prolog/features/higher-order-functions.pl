apply_twice(Operation, Value, Result) :-
    call(Operation, Value, Intermediate),
    call(Operation, Intermediate, Result).

add_three(X, Y) :- Y is X + 3.
double(X, Y) :- Y is X * 2.

main :-
    apply_twice(add_three, 4, First),
    apply_twice(double, 3, Second),
    First =:= 10,
    Second =:= 12,
    format('~d ~d~n', [First, Second]).
