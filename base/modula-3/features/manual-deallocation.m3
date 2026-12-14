UNSAFE MODULE ManualDeallocation;

TYPE
  IntBuffer = UNTRACED REF ARRAY OF INTEGER;

PROCEDURE SumAndDispose (): INTEGER =
VAR
  buffer := NEW (IntBuffer, 4);
  total: INTEGER := 0;
BEGIN
  buffer[0] := 5;
  buffer[1] := 10;
  buffer[2] := 15;
  buffer[3] := 20;
  FOR i := FIRST (buffer^) TO LAST (buffer^) DO
    total := total + buffer[i];
  END;
  DISPOSE (buffer);
  <* ASSERT buffer = NIL *>
  RETURN total;
END SumAndDispose;

BEGIN
  EVAL SumAndDispose ();
END ManualDeallocation.
