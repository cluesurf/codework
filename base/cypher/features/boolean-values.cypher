WITH true AS isReady, false AS hasError
RETURN
  (isReady AND NOT hasError) AS canRun,
  (NOT isReady OR hasError) AS blocked,
  (1 IS :: BOOLEAN) AS intIsBoolean;
