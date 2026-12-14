MODULE Main;

IMPORT Code, Fmt, IO, Params, Scan, Text, FloatMode, Lex;

VAR
  limit: INTEGER := 1000000;
  iterations: INTEGER := 1;
  sawLimit: BOOLEAN := FALSE;
  i: INTEGER := 1;
  arg: TEXT;
  res: Code.SieveResult;
BEGIN
  WHILE i < Params.Count DO
    arg := Params.Get (i);
    IF Text.Equal (arg, "--iterations") AND (i + 1 < Params.Count) THEN
      TRY
        iterations := Scan.Int (Params.Get (i + 1));
      EXCEPT
        Lex.Error, FloatMode.Trap => iterations := 1;
      END;
      IF iterations < 1 THEN iterations := 1; END;
      INC (i, 2);
    ELSIF NOT sawLimit THEN
      TRY
        limit := Scan.Int (arg);
        sawLimit := TRUE;
      EXCEPT
        Lex.Error, FloatMode.Trap =>
      END;
      INC (i);
    ELSE
      INC (i);
    END;
  END;

  FOR k := 1 TO iterations DO
    res := Code.SievePrimes (limit);
  END;

  IO.Put (
    Fmt.LongInt (res.count) & " " &
    Fmt.LongInt (res.lastPrime) & " " &
    Fmt.LongInt (res.sum) & "\n"
  );
END Main.
