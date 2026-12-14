' QBasic's built-in IDE auto-formats keywords to UPPERCASE and normalizes spacing
DECLARE FUNCTION Greet$ (person AS STRING)
PRINT Greet$("Ada")
END

FUNCTION Greet$ (person AS STRING)
  Greet$ = "Hello, " + person + "!"
END FUNCTION
