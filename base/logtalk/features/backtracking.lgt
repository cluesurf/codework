:- object(palette).

    :- public(valid_color/1).

    color(red).
    color(green).
    color(blue).

    allowed(blue).

    valid_color(Color) :-
        color(Color),
        allowed(Color).

:- end_object.
