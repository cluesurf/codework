UNSAFE MODULE RawPointers;

TYPE
  IntPointer = UNTRACED REF INTEGER;

PROCEDURE WriteThroughPointer (): INTEGER =
VAR
  count: INTEGER := 10;
  pointer: IntPointer;
BEGIN
  pointer := LOOPHOLE (ADR (count), IntPointer);
  pointer^ := 25;
  RETURN count;
END WriteThroughPointer;

BEGIN
  EVAL WriteThroughPointer ();
END RawPointers.
