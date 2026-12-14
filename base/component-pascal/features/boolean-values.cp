MODULE BooleanValues;

  PROCEDURE Evaluate* (OUT ok, blocked: BOOLEAN);
    VAR isReady, hasError: BOOLEAN;
  BEGIN
    isReady := TRUE;
    hasError := FALSE;
    ok := isReady & ~hasError;
    blocked := ~isReady OR hasError
    (* Integers such as 1 are rejected where BOOLEAN is required *)
  END Evaluate;

END BooleanValues.
