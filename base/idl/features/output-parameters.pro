FUNCTION try_parse_port, text, port
  COMPILE_OPT idl2
  CATCH, err
  IF err NE 0 THEN BEGIN
    CATCH, /CANCEL
    port = 0L
    RETURN, 0B
  ENDIF

  parsed = LONG(text)
  IF STRTRIM(parsed, 2) NE STRTRIM(text, 2) THEN MESSAGE, 'Invalid port'
  port = parsed
  RETURN, 1B
END

ok1 = try_parse_port('8080', port1)
ok2 = try_parse_port('abc', port2)
PRINT, ok1, port1
PRINT, ok2, port2
END
