:- object(dynamic_types).

    :- public(demo/2).

    demo(Sum, Length) :-
        Slot1 = 10,
        Sum is Slot1 + 5,
        Slot2 = ten,
        atom_length(Slot2, Length).

:- end_object.
