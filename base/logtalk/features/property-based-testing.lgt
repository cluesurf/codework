:- object(reverse_props, extends(lgtunit)).

    quick_check(reverse_roundtrip, reverse_id(+list(integer)), [n(100)]).

    reverse_id(Xs) :-
        lists::reverse(Xs, Rev),
        lists::reverse(Rev, Xs).

:- end_object.
