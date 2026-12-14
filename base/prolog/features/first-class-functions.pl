% Prolog stores predicate names as ordinary atoms and invokes them via call/3.
add_one(X, Y) :- Y is X + 1.
square(X, Y) :- Y is X * X.

apply_all([], Value, Value).
apply_all([Operation | Rest], Value, Result) :-
    call(Operation, Value, Next),
    apply_all(Rest, Next, Result).

main :-
    apply_all([add_one, square], 3, Result),
    Result =:= 16,
    format('result = ~d~n', [Result]).
