MODULE CharacterLiterals;

CONST
  Letter: CHAR = 'A';
  Omega: WIDECHAR = W'\u03A9';

PROCEDURE LetterCode (): INTEGER =
BEGIN
  RETURN ORD (Letter);
END LetterCode;

PROCEDURE OmegaCode (): INTEGER =
BEGIN
  RETURN ORD (Omega);
END OmegaCode;

BEGIN
  EVAL LetterCode ();
  EVAL OmegaCode ();
END CharacterLiterals.
