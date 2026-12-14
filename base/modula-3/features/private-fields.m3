(* Public interface SecretCounter.i3 hides the `count` field completely:
   INTERFACE SecretCounter;
   TYPE
     Public = OBJECT METHODS next (): INTEGER; END;
     T <: Public;
   PROCEDURE Create (): T;
   END SecretCounter. *)
MODULE SecretCounter;

REVEAL
  T = Public BRANDED "SecretCounter.T" OBJECT
    count: INTEGER := 0;
  OVERRIDES
    next := Next;
  END;

PROCEDURE Create (): T =
BEGIN
  RETURN NEW (T);
END Create;

PROCEDURE Next (self: T): INTEGER =
BEGIN
  INC (self.count);
  RETURN self.count;
END Next;

BEGIN
END SecretCounter.
