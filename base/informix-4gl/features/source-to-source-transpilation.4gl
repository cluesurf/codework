-- c4gl transpiles greet.4gl -> greet.ec (ESQL/C) -> greet.c -> native binary.
MAIN
  DISPLAY greet("Ada")
END MAIN

FUNCTION greet(name)
  DEFINE name CHAR(20)
  DEFINE out CHAR(40)
  LET out = "Hello, ", name CLIPPED, "!"
  RETURN out CLIPPED
END FUNCTION
