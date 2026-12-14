DEFINE base INTEGER

MAIN
  LET base = 10
  DISPLAY caller()
END MAIN

FUNCTION addBase(x)
  DEFINE x INTEGER
  RETURN x + base
END FUNCTION

FUNCTION caller()
  DEFINE base INTEGER
  LET base = 100
  -- addBase reads module-level base (10), not caller's local base (100).
  RETURN addBase(5)
END FUNCTION
