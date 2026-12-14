Bool isReady = True;
Bool hasError = False;
Bool canRun = isReady && !hasError;   // True
Bool blocked = !isReady || hasError;  // False
// Passing integer 1 where Bool is expected is a static type error
