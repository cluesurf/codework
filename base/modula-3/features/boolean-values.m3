MODULE BooleanValues;

VAR
  isReady: BOOLEAN := TRUE;
  hasError: BOOLEAN := FALSE;
  readyClean: BOOLEAN;
  failedCheck: BOOLEAN;
  orderCheck: BOOLEAN;
BEGIN
  readyClean := isReady AND NOT hasError;
  failedCheck := (NOT isReady) OR hasError;
  orderCheck := FALSE OR (3 > 5);
  (* Using an integer like 1 where a BOOLEAN is required is a static type error. *)
  <* ASSERT readyClean *>
  <* ASSERT NOT failedCheck *>
  <* ASSERT NOT orderCheck *>
END BooleanValues.
