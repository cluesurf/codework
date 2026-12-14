:- object(greetings).

    :- public(parse/1).

    greeting --> [hello], [world].
    greeting --> [hi], [there].

    parse(Tokens) :-
        phrase(greeting, Tokens).

:- end_object.
