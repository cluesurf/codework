(* Interface CounterSig.i3 exposes T, Zero, Inc, and Value while hiding Reset:
   INTERFACE CounterSig;
   TYPE T <: REFANY;
   PROCEDURE Zero (): T;
   PROCEDURE Inc (counter: T): T;
   PROCEDURE Value (counter: T): INTEGER;
   END CounterSig. *)
MODULE Counter EXPORTS CounterSig;

REVEAL
  T = BRANDED "Counter.T" REF INTEGER;

PROCEDURE Reset (counter: T) =
BEGIN
  counter^ := 0;
END Reset;

PROCEDURE Zero (): T =
VAR
  counter := NEW (T);
BEGIN
  Reset (counter);
  RETURN counter;
END Zero;

PROCEDURE Inc (counter: T): T =
VAR
  next := NEW (T);
BEGIN
  next^ := counter^ + 1;
  RETURN next;
END Inc;

PROCEDURE Value (counter: T): INTEGER =
BEGIN
  RETURN counter^;
END Value;

BEGIN
END Counter.
