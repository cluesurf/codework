# Nickel uses call-by-need: unused arguments are never evaluated and shared thunks evaluate once.
let add_self = fun lazy_value => lazy_value + lazy_value in
let ignore_first = fun _unused fallback => fallback in
let compute_score = 20 + 1 in
{
  ignored = ignore_first (std.fail_with "never forced") 9,
  doubled = add_self compute_score,
}
