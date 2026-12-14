MODULE ConditionalStatements;

PROCEDURE RecordSign (n: INTEGER; VAR log: ARRAY OF TEXT; VAR count: INTEGER) =
BEGIN
  IF n > 0 THEN
    log[count] := "pos";
  ELSIF n = 0 THEN
    log[count] := "zero";
  ELSE
    log[count] := "neg";
  END;
  INC (count);
END RecordSign;

VAR
  entries: ARRAY [0..2] OF TEXT;
  used: INTEGER := 0;
BEGIN
  RecordSign (4, entries, used);
  RecordSign (0, entries, used);
  RecordSign (-9, entries, used);
END ConditionalStatements.
