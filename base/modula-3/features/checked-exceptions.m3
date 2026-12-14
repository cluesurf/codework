MODULE CheckedExceptions;

IMPORT FloatMode, Lex, Scan;

EXCEPTION
  PortFormatException (TEXT);

PROCEDURE ReadPort (text: TEXT): INTEGER RAISES {PortFormatException} =
BEGIN
  TRY
    RETURN Scan.Int (text);
  EXCEPT
  | Lex.Error, FloatMode.Trap => RAISE PortFormatException (text);
  END;
END ReadPort;

VAR
  port: INTEGER := 0;
BEGIN
  TRY
    port := ReadPort ("8080");
    port := ReadPort ("bad");
  EXCEPT
  | PortFormatException => port := -1;
  END;
  EVAL port;
END CheckedExceptions.
