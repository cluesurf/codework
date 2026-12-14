pub fn evaluate_flags() -> #(Bool, Bool, Bool) {
  let is_ready = True
  let has_error = False
  // Gleam enforces strict Bool typing; integers such as 1 are rejected as booleans.
  let ready_and_clean = is_ready && !has_error
  let failed = !is_ready || has_error
  let comparison = False || 3 > 5
  #(ready_and_clean, failed, comparison)
}
