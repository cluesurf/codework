:- object(radix).

    :- public(all_equal/1).

    all_equal(Value) :-
        Bin = 0b101010,
        Oct = 0o52,
        Hex = 0x2A,
        Bin =:= Oct,
        Oct =:= Hex,
        Value = Bin.

:- end_object.
