MODULE InfixApplication;

  PROCEDURE Divides* (a, b: INTEGER): BOOLEAN;
  BEGIN
    (* Built-in word operator MOD applies in infix position *)
    RETURN b MOD a = 0
  END Divides;

  PROCEDURE Check* (): BOOLEAN;
  BEGIN
    RETURN Divides(3, 12)
  END Check;

END InfixApplication.
