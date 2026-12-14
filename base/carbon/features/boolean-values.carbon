library "boolean_values";

fn EvaluateBooleans() -> (bool, bool) {
  let is_ready: bool = true;
  let has_error: bool = false;
  // Integers such as 1 are rejected where a `bool` expression is required.
  let can_proceed: bool = is_ready and not has_error;
  let blocked: bool = not is_ready or has_error;
  return (can_proceed, blocked);
}
