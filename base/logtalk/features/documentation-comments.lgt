:- object(math).

    :- info([
        version is 1:0:0,
        comment is 'Arithmetic helper predicates.'
    ]).

    :- public(double/2).
    :- mode(double(+integer, -integer), one).
    :- info(double/2, [
        comment is 'Doubles integer N into Result.',
        argnames is ['N', 'Result']
    ]).

    double(N, Result) :-
        Result is N * 2.

:- end_object.
