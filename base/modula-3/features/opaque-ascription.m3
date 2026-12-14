(* Interface Distance.i3 seals T opaquely so callers cannot treat Meters.T as INTEGER:
   INTERFACE Distance;
   TYPE T <: REFANY;
   PROCEDURE OfInt (meters: INTEGER): T;
   PROCEDURE Add (left, right: T): T;
   PROCEDURE ToInt (distance: T): INTEGER;
   END Distance. *)
MODULE Meters EXPORTS Distance;

REVEAL
  T = BRANDED "Meters.T" REF INTEGER;

PROCEDURE OfInt (meters: INTEGER): T =
VAR
  wrapped := NEW (T);
BEGIN
  wrapped^ := meters;
  RETURN wrapped;
END OfInt;

PROCEDURE Add (left, right: T): T =
BEGIN
  RETURN OfInt (left^ + right^);
END Add;

PROCEDURE ToInt (distance: T): INTEGER =
BEGIN
  RETURN distance^;
END ToInt;

BEGIN
END Meters.
