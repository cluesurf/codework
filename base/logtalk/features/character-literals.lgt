:- object(chars).

    :- public(scalar_codes/2).

    scalar_codes(LetterCode, OmegaCode) :-
        Letter = 'A',
        Omega = 'Ω',
        char_code(Letter, LetterCode),
        char_code(Omega, OmegaCode).

:- end_object.
