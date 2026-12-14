:- object(fixed_ints).

    :- public(byte_sizes/3).

    in_range(Value, Min, Max) :-
        integer(Value),
        Value >= Min,
        Value =< Max.

    byte_sizes(1, 2, 8) :-
        in_range(127, -128, 127),
        in_range(65535, 0, 65535),
        in_range(1000000000000, -9223372036854775808, 9223372036854775807).

:- end_object.
