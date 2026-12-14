main :-
    Binary = 0b101010,
    Octal = 0o52,
    Hexadecimal = 0x2A,
    Binary =:= 42,
    Octal =:= 42,
    Hexadecimal =:= 42,
    Binary =:= Octal,
    Octal =:= Hexadecimal,
    format('~d ~d ~d~n', [Binary, Octal, Hexadecimal]).
