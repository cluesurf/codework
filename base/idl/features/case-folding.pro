FUNCTION run_counter
  COMPILE_OPT idl2
  ; IDL identifiers are case-insensitive: all three spellings share one variable.
  TotalCount = 0L
  totalcount = totalcount + 1L
  totalcount = totalcount + 1L
  RETURN, TOTALCOUNT
END

PRINT, run_counter()
END
