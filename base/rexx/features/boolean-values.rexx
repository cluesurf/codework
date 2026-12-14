/* REXX represents booleans strictly as 1 (true) and 0 (false) */
is_ready = 1
has_error = 0

say (is_ready & \has_error)
say (\is_ready | has_error)
say (has_error | (3 > 5))
if 1 then say "integer 1 is accepted as true"
say datatype(is_ready, "Whole")
exit 0
