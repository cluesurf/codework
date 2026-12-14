:- use_module(library(plunit)).

add(A, B, Sum) :-
    Sum is A + B.

:- begin_tests(add).

test(adds_integers) :-
    add(2, 3, Sum),
    Sum =:= 5.

:- end_tests(add).

main :-
    run_tests(add).
