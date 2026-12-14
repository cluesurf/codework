MODULE SetLiterals;

  CONST
    Red = 0; Blue = 1; Green = 2;

  PROCEDURE TagCount* (): INTEGER;
    VAR tags: SET; i, count: INTEGER;
  BEGIN
    tags := {Red, Blue, Red, Green};
    count := 0;
    FOR i := 0 TO 31 DO
      IF i IN tags THEN INC(count) END
    END;
    RETURN count
  END TagCount;

END SetLiterals.
