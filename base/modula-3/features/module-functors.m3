(* Generic interface MakeCounter.ig:
   GENERIC INTERFACE MakeCounter (Step);
   PROCEDURE Increment (value: INTEGER): INTEGER;
   END MakeCounter.

   Instantiation:
   INTERFACE CounterByFive = MakeCounter (StepFive) END CounterByFive.
   MODULE CounterByFive = MakeCounter (StepFive) END CounterByFive. *)
GENERIC MODULE MakeCounter (Step);

PROCEDURE Increment (value: INTEGER): INTEGER =
BEGIN
  RETURN value + Step.Delta;
END Increment;

BEGIN
END MakeCounter.
