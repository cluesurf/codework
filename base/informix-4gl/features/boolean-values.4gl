MAIN
  DEFINE isReady, hasError SMALLINT
  DEFINE ok, fail SMALLINT

  LET isReady = TRUE
  LET hasError = FALSE
  LET ok = isReady AND (NOT hasError)
  LET fail = (NOT isReady) OR hasError
  -- Informix-4GL represents TRUE as 1 and FALSE as 0 in SMALLINT.
  DISPLAY ok, " ", fail
END MAIN
