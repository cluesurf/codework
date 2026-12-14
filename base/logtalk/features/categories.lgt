:- category(formatting, complements(string_obj)).

    :- public(shouted/2).

    shouted(Text, Shouted) :-
        upcase_atom(Text, Upper),
        atom_concat(Upper, '!', Shouted).

:- end_category.
