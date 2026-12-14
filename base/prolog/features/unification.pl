main :-
    pair(X, node(3, Y)) = pair(10, node(Z, 20)),
    X =:= 10,
    Y =:= 20,
    Z =:= 3,
    \+ (pair(1, 2) = pair(1, 3)),
    format('x=~d y=~d z=~d~n', [X, Y, Z]).
