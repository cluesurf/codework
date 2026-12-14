MODULE Threads;

IMPORT Thread;

TYPE
  IntSlice = ARRAY [0..2] OF INTEGER;
  SumWorker = Thread.Closure OBJECT
    values: IntSlice;
    subtotal: INTEGER := 0;
  OVERRIDES
    apply := RunSum;
  END;

PROCEDURE RunSum (self: SumWorker): REFANY =
VAR
  total: INTEGER := 0;
BEGIN
  FOR i := FIRST (self.values) TO LAST (self.values) DO
    total := total + self.values[i];
  END;
  self.subtotal := total;
  RETURN NIL;
END RunSum;

PROCEDURE ThreadedSum (left, right: IntSlice): INTEGER =
VAR
  firstWorker := NEW (SumWorker, values := left);
  secondWorker := NEW (SumWorker, values := right);
  firstThread := Thread.Fork (firstWorker);
  secondThread := Thread.Fork (secondWorker);
BEGIN
  EVAL Thread.Join (firstThread);
  EVAL Thread.Join (secondThread);
  RETURN firstWorker.subtotal + secondWorker.subtotal;
END ThreadedSum;

BEGIN
  EVAL ThreadedSum (IntSlice {1, 2, 3}, IntSlice {4, 5, 6});
END Threads.
