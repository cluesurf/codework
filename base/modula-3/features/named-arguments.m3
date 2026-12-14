MODULE NamedArguments;

IMPORT Fmt;

PROCEDURE Connect (host: TEXT; port: INTEGER; tls: BOOLEAN): TEXT =
VAR
  scheme: TEXT := "http";
BEGIN
  IF tls THEN
    scheme := "https";
  END;
  RETURN scheme & "://" & host & ":" & Fmt.Int (port);
END Connect;

BEGIN
  EVAL Connect (tls := TRUE, port := 443, host := "example.com");
END NamedArguments.
