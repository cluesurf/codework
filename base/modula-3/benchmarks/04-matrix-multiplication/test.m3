MODULE Main;

IMPORT Code, FileRd, Fmt, IO, Lex, Params, Rd, Scan, Text, FloatMode, OSError, Thread;

PROCEDURE Fmt6 (val: LONGREAL): TEXT =
BEGIN
  RETURN Fmt.LongReal (val, style := Fmt.Style.Fix, prec := 6);
END Fmt6;

VAR
  inputPath: TEXT := "";
  iterations: INTEGER := 1;
  i: INTEGER := 1;
  arg: TEXT;
  rd: Rd.T;
  n, total: INTEGER;
  a, b: Code.RealBuffer;
  res: Code.MatrixSummary;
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
    ELSIF Text.Empty (inputPath) THEN
      inputPath := arg;
      INC (i);
    ELSE
      INC (i);
    END;
  END;

  TRY
    rd := FileRd.Open (inputPath);
    n := Lex.Int (rd);
    total := n * n;
    a := NEW (Code.RealBuffer, total);
    b := NEW (Code.RealBuffer, total);
    FOR idx := 0 TO total - 1 DO
      a[idx] := Lex.LongReal (rd);
    END;
    FOR idx := 0 TO total - 1 DO
      b[idx] := Lex.LongReal (rd);
    END;
    Rd.Close (rd);
  EXCEPT
    OSError.E, Rd.Failure, Lex.Error, FloatMode.Trap, Thread.Alerted => RETURN;
  END;

  FOR k := 1 TO iterations DO
    res := Code.MultiplyMatrices (n, a, b);
  END;

  IO.Put ("size " & Fmt.Int (res.size) & "\n");
  IO.Put ("trace " & Fmt6 (res.trace) & "\n");
  IO.Put ("sum " & Fmt6 (res.sum) & "\n");
  IO.Put (
    "corners " & Fmt6 (res.c00) & " " &
    Fmt6 (res.cmid) & " " & Fmt6 (res.cnn) & "\n"
  );
END Main.
