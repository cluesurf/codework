MODULE Main;

IMPORT Code, IO, Params, Scan, Text, FloatMode, Lex;

VAR
  iterations: INTEGER := 1;
  i: INTEGER := 1;
  arg: TEXT;
  message: TEXT := "";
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
    ELSE
      INC (i);
    END;
  END;

  FOR k := 1 TO iterations DO
    message := Code.Greeting ();
  END;
  IO.Put (message & "\n");
END Main.
