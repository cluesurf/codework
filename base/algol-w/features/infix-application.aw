BEGIN
  LOGICAL PROCEDURE DIVIDES (INTEGER VALUE A, B);
    (B REM A) = 0;

  COMMENT Built-in keyword operators such as REM apply in infix position ;
  LOGICAL DIRECT, VIAFUNC;
  DIRECT := (12 REM 3) = 0;
  VIAFUNC := DIVIDES(3, 12);
  WRITE(DIRECT, VIAFUNC)
END.
