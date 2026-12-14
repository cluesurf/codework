:- module character_literals.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module char, list, string.

main(!IO) :-
    Letter = 'A',
    Omega = 'Ω',
    LetterCode = char.to_int(Letter),
    OmegaCode = char.to_int(Omega),
    io.format("letter %c -> %d\n", [c(Letter), i(LetterCode)], !IO),
    io.format("omega %c -> %d\n", [c(Omega), i(OmegaCode)], !IO).
