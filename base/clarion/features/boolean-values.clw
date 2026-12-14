  PROGRAM
  MAP
  END
isReady  BOOL(TRUE)
hasError BOOL(FALSE)
check1   BOOL
check2   BOOL

  CODE
  check1 = CHOOSE(isReady AND NOT hasError, TRUE, FALSE)
  check2 = CHOOSE(NOT isReady OR hasError, TRUE, FALSE)
  MESSAGE('check1=' & check1 & ' check2=' & check2)
