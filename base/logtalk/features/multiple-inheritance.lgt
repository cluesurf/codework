:- object(printable).
    :- public(print_label/1).
    print_label(label).
:- end_object.

:- object(serializable).
    :- public(to_bytes/1).
    to_bytes([1, 2]).
:- end_object.

:- object(document, extends((printable, serializable))).
:- end_object.
