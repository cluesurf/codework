:- category(timestamped).
    :- public(tag/2).
    tag(Text, Tagged) :-
        atom_concat('[2026] ', Text, Tagged).
:- end_category.

:- object(note, imports(timestamped)).
:- end_object.

:- object(alert, imports(timestamped)).
:- end_object.
