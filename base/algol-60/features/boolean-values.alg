begin
  Boolean isReady, hasError, canRun, blocked;
  isReady := true;
  hasError := false;
  canRun := isReady and not hasError;
  blocked := not isReady or hasError;
  comment integers cannot be used directly where Boolean is required ;
  if canRun and not blocked then
    outstring(1, "ready")
end
