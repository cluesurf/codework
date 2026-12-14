(* Internal interface MathInternal.i3 declares Clamp (x, low, high: INTEGER): INTEGER.
   Facade interface Prelude.i3 publicly reexports it:
   INTERFACE Prelude;
   IMPORT MathInternal;
   CONST Clamp = MathInternal.Clamp;
   END Prelude. *)
MODULE Main;

IMPORT Prelude;

VAR
  clampedHigh := Prelude.Clamp (15, 0, 10);
  clampedLow := Prelude.Clamp (-2, 0, 10);
BEGIN
  EVAL clampedHigh;
  EVAL clampedLow;
END Main.
