:- object(bits).

    :- public(ops/4).

    ops(And, Or, Xor, Not4) :-
        MaskA = 0b1100,
        MaskB = 0b1010,
        And is MaskA /\ MaskB,
        Or is MaskA \/ MaskB,
        Xor is MaskA xor MaskB,
        Not4 is (\ MaskA) /\ 0b1111.

:- end_object.
