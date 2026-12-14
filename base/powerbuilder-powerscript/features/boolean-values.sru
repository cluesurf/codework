public function boolean of_check_flags ();
boolean lb_ready = TRUE
boolean lb_has_error = FALSE
boolean lb_ok, lb_fail

lb_ok = lb_ready AND NOT lb_has_error
lb_fail = NOT lb_ready OR lb_has_error
// Integers like 1 cannot be assigned directly to boolean variables
RETURN lb_ok AND NOT lb_fail
end function
