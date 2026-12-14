code_point(Character, Code) :-
    char_code(Character, Code).

main :-
    Letter = 'A',
    Omega = 'Ω',
    code_point(Letter, LetterCode),
    code_point(Omega, OmegaCode),
    LetterCode =:= 0'A,
    OmegaCode =:= 0'Ω,
    LetterCode =:= 65,
    OmegaCode =:= 937,
    format('~w -> ~d, ~w -> ~d~n', [Letter, LetterCode, Omega, OmegaCode]).
