// Distinct bool type with logical not, and, or operators
let is_ready = true
let has_error = false
let can_run = is_ready and not has_error
let blocked = not is_ready or has_error
// Integers require explicit bool(1) conversion where bool is expected

assert can_run and not blocked
print([can_run, blocked])
