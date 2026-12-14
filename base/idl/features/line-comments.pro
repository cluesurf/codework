; Compute twice the supplied integer argument.
FUNCTION double_value, n
  COMPILE_OPT idl2
  RETURN, 2L * n ; Multiply n by 2 and return the product.
END

PRINT, double_value(6)
PRINT, double_value(-3)
END
