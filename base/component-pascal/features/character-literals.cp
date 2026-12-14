MODULE CharLiterals;

  PROCEDURE CodePoints* (OUT asciiCode, omegaCode: INTEGER);
    VAR
      letter: CHAR;
      omega: CHAR;
  BEGIN
    letter := 'A';
    omega := 03A9X;
    asciiCode := ORD(letter);
    omegaCode := ORD(omega)
  END CodePoints;

END CharLiterals.
