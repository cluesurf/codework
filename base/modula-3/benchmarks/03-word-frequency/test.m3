MODULE Main;

IMPORT Code, FileRd, Fmt, IO, Params, Rd, Scan, Text, OSError, FloatMode, Lex, Thread;

VAR
  inputPath: TEXT := "";
  topN: INTEGER := 10;
  iterations: INTEGER := 1;
  pos: INTEGER := 0;
  i: INTEGER := 1;
  arg, content: TEXT;
  rd: Rd.T;
  res: Code.FrequencyResult;
  limit: INTEGER;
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
      INC (pos);
      IF pos = 1 THEN
        inputPath := arg;
      ELSIF pos = 2 THEN
        TRY
          topN := Scan.Int (arg);
        EXCEPT
          Lex.Error, FloatMode.Trap => topN := 10;
        END;
      END;
      INC (i);
    END;
  END;

  content := "";
  TRY
    rd := FileRd.Open (inputPath);
    content := Rd.GetText (rd, LAST (CARDINAL));
    Rd.Close (rd);
  EXCEPT
    OSError.E, Rd.Failure, Thread.Alerted => content := "";
  END;

  FOR k := 1 TO iterations DO
    res := Code.CountWords (content);
  END;

  limit := MIN (topN, res.uniqueWords);
  FOR k := 0 TO limit - 1 DO
    IO.Put (res.entries[k].word & " " & Fmt.Int (res.entries[k].count) & "\n");
  END;
  IO.Put (
    "total " & Fmt.Int (res.totalWords) &
    " unique " & Fmt.Int (res.uniqueWords) & "\n"
  );
END Main.
