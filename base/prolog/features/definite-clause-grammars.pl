greeting --> [hello], [world].
greeting --> [hi], [there].

main :-
    (phrase(greeting, [hello, world]) -> Valid = true ; Valid = false),
    (phrase(greeting, [hello, moon]) -> Invalid = true ; Invalid = false),
    Valid == true,
    Invalid == false,
    format('valid=~w invalid=~w~n', [Valid, Invalid]).
