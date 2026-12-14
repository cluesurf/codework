MODULE Exceptions;

IMPORT FloatMode, Lex, Scan;

EXCEPTION
  NonPositive;

PROCEDURE ParsePositive (text: TEXT): INTEGER RAISES {NonPositive} =
VAR
  parsed: INTEGER;
BEGIN
  TRY
    parsed := Scan.Int (text);
  EXCEPT
  | Lex.Error, FloatMode.Trap => RAISE NonPositive;
  END;
  IF parsed <= 0 THEN
    RAISE NonPositive;
  END;
  RETURN parsed;
END ParsePositive;

PROCEDURE SafePositive (text: TEXT): INTEGER =
BEGIN
  TRY
    RETURN ParsePositive (text);
  EXCEPT
  | NonPositive => RETURN 0;
  END;
END SafePositive;

BEGIN
  EVAL SafePositive ("12");
  EVAL SafePositive ("-4");
END Exceptions.
