MODULE FinallyBlocks;

EXCEPTION
  WorkFailed;

PROCEDURE RunWithCleanup (
  shouldFail: BOOLEAN;
  VAR log: ARRAY OF TEXT;
  VAR count: INTEGER
) RAISES {WorkFailed} =
BEGIN
  TRY
    log[count] := "open";
    INC (count);
    IF shouldFail THEN
      RAISE WorkFailed;
    END;
  FINALLY
    log[count] := "closed";
    INC (count);
  END;
END RunWithCleanup;

VAR
  events: ARRAY [0..3] OF TEXT;
  used: INTEGER := 0;
  failed: BOOLEAN := FALSE;
BEGIN
  TRY
    RunWithCleanup (FALSE, events, used);
    RunWithCleanup (TRUE, events, used);
  EXCEPT
  | WorkFailed => failed := TRUE;
  END;
  <* ASSERT failed AND (used = 4) *>
END FinallyBlocks.
