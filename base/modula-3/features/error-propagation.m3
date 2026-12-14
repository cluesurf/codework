MODULE ErrorPropagation;

IMPORT FloatMode, Lex, Scan;

EXCEPTION
  PortError (TEXT);

PROCEDURE ParsePort (raw: TEXT): INTEGER RAISES {PortError} =
BEGIN
  TRY
    RETURN Scan.Int (raw);
  EXCEPT
  | Lex.Error, FloatMode.Trap => RAISE PortError ("invalid integer");
  END;
END ParsePort;

PROCEDURE CheckPrivileged (port: INTEGER): INTEGER RAISES {PortError} =
BEGIN
  IF port < 1024 THEN
    RAISE PortError ("privileged port");
  END;
  RETURN port;
END CheckPrivileged;

PROCEDURE OpenPort (raw: TEXT): INTEGER RAISES {PortError} =
BEGIN
  RETURN CheckPrivileged (ParsePort (raw));
END OpenPort;

BEGIN
  TRY
    EVAL OpenPort ("8080");
    EVAL OpenPort ("80");
  EXCEPT
  | PortError (reason) => EVAL reason;
  END;
END ErrorPropagation.
