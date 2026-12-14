MODULE DefaultFieldValues;

TYPE
  ServerOptions = RECORD
    host: TEXT := "localhost";
    port: INTEGER := 8080;
    tls: BOOLEAN := FALSE;
  END;

VAR
  options := ServerOptions {port := 9000};
BEGIN
  <* ASSERT options.port = 9000 *>
  <* ASSERT NOT options.tls *>
END DefaultFieldValues.
