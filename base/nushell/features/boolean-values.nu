let is_ready: bool = true
let has_error: bool = false

let can_proceed = $is_ready and (not $has_error)
let failed = (not $is_ready) or $has_error
let strict_bool = (($is_ready | describe) == "bool")

# Nushell rejects integers where booleans are required (`if 1 { ... }` errors).
print {
  can_proceed: $can_proceed
  failed: $failed
  strict_bool: $strict_bool
}
