% Compiles unchanged across SWI-Prolog, GNU Prolog, SICStus, and Trealla.
:- object(shared_greeter).

    :- public(greet/2).

    greet(Name, Greeting) :-
        atom_concat('Hello, ', Name, Prefix),
        atom_concat(Prefix, '!', Greeting).

:- end_object.
