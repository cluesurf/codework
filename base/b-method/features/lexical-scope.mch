MACHINE LexicalScope
CONSTANTS base
PROPERTIES base = 10
DEFINITIONS
  addBase(x) == (x + base)
OPERATIONS
  res <-- runWithLocal =
  BEGIN
    LET localBase BE localBase = 100 IN
      // addBase resolves the surrounding constant base = 10
      res := addBase(5)
    END
  END
END
