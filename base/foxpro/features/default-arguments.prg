? greet("Ada")       && "Hello, Ada!"
? greet("Ada", "?")  && "Hello, Ada?"

FUNCTION greet(name, punctuation)
  IF PCOUNT() < 2
    punctuation = "!"
  ENDIF
  RETURN "Hello, " + name + punctuation
ENDFUNC
