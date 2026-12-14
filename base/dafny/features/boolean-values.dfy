method Main() {
  var isReady: bool := true;
  var hasError: bool := false;
  var canRun: bool := isReady && !hasError;
  var blocked: bool := !isReady || hasError || (3 > 5);
  // Integers such as 1 are rejected where a bool is required.
  assert canRun && !blocked;
  print canRun, ", ", blocked, "\n";
}
