MODULE Monitors;

IMPORT Thread;

TYPE
  BoundedSlot = MUTEX OBJECT
    changed: Thread.Condition;
    hasValue: BOOLEAN := FALSE;
    stored: INTEGER := 0;
  METHODS
    put (value: INTEGER) := Put;
    take (): INTEGER := Take;
  END;

  Producer = Thread.Closure OBJECT
    slot: BoundedSlot;
    payload: INTEGER;
  OVERRIDES
    apply := Produce;
  END;

PROCEDURE Put (self: BoundedSlot; value: INTEGER) =
BEGIN
  LOCK self DO
    WHILE self.hasValue DO Thread.Wait (self, self.changed); END;
    self.stored := value; self.hasValue := TRUE;
    Thread.Signal (self.changed);
  END;
END Put;

PROCEDURE Take (self: BoundedSlot): INTEGER =
VAR value: INTEGER;
BEGIN
  LOCK self DO
    WHILE NOT self.hasValue DO Thread.Wait (self, self.changed); END;
    value := self.stored; self.hasValue := FALSE;
    Thread.Signal (self.changed);
  END;
  RETURN value;
END Take;

PROCEDURE Produce (self: Producer): REFANY =
BEGIN self.slot.put (self.payload); RETURN NIL; END Produce;

VAR
  slot := NEW (BoundedSlot, changed := NEW (Thread.Condition));
  worker := Thread.Fork (NEW (Producer, slot := slot, payload := 99));
BEGIN
  <* ASSERT slot.take () = 99 *>
  EVAL Thread.Join (worker);
END Monitors.
