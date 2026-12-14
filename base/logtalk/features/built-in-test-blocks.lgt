:- object(math).
    :- public(add/3).
    add(A, B, Sum) :- Sum is A + B.
:- end_object.

:- object(tests, extends(lgtunit)).
    test(add_two_and_three, true(Sum == 5)) :-
        math::add(2, 3, Sum).
:- end_object.
