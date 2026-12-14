:- object(determinism_demo).

    :- public([double_value/2, parse_positive/2]).
    :- mode(double_value(+integer, -integer), one).
    :- mode(parse_positive(+atom, -integer), zero_or_one).

    double_value(N, Doubled) :-
        Doubled is N * 2.

    parse_positive(Atom, Value) :-
        atom_number(Atom, Value),
        Value > 0.

:- end_object.
