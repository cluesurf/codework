namespace BooleanDemo;

method EvaluateFlags: tuple of (Boolean, Boolean);
begin
  var isReady: Boolean := true;
  var hasError: Boolean := false;
  var canProceed := isReady and not hasError;
  var failed := (not isReady) or hasError;
  // Integers such as 1 are not implicitly convertible to Boolean
  exit (canProceed, failed);
end;

end.
