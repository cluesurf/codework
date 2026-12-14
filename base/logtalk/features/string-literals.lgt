:- object(strings).

    :- public(check_greeting/1).

    check_greeting(EndsWithNewline) :-
        Greeting = 'Hello, "world"\n',
        atom_codes(Greeting, Codes),
        lists::last(Codes, LastCode),
        (LastCode =:= 10 -> EndsWithNewline = true ; EndsWithNewline = false).

:- end_object.
