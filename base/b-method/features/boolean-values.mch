MACHINE BoolOps
CONSTANTS isReady, hasError, canRun, blocked
PROPERTIES
  isReady : BOOL & hasError : BOOL &
  isReady = TRUE & hasError = FALSE &
  canRun = bool(isReady = TRUE & hasError = FALSE) &
  blocked = bool(isReady = FALSE or hasError = TRUE)
ASSERTIONS
  canRun = TRUE & blocked = FALSE
END
