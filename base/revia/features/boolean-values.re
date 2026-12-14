re 0.1 compact
unit @booleans

fn @check_flags() -> (bool, bool) {
  %is_ready = true
  %has_error = false
  // Integers such as 1 are rejected where bool is required.
  %can_run = %is_ready && !%has_error
  %blocked = !%is_ready || %has_error
  return (%can_run, %blocked)
}
