MACHINE PortParser
OPERATIONS
  ok, port <-- tryParsePort(text) =
  PRE text : STRING
  THEN
    IF text = "8080" THEN
      ok := TRUE || port := 8080
    ELSE
      ok := FALSE || port := 0
    END
  END
END
