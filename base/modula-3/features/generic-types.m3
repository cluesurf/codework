(* Companion generic interface FirstOrDefault.ig:
   GENERIC INTERFACE FirstOrDefault (Elem);
   PROCEDURE First (READONLY items: ARRAY OF Elem.T; fallback: Elem.T): Elem.T;
   END FirstOrDefault.

   Instantiations:
   INTERFACE IntFirst = FirstOrDefault (Integer) END IntFirst.
   INTERFACE TextFirst = FirstOrDefault (Text) END TextFirst. *)
GENERIC MODULE FirstOrDefault (Elem);

PROCEDURE First (READONLY items: ARRAY OF Elem.T; fallback: Elem.T): Elem.T =
BEGIN
  IF NUMBER (items) = 0 THEN
    RETURN fallback;
  END;
  RETURN items[FIRST (items)];
END First;

BEGIN
END FirstOrDefault.
