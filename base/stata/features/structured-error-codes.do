clear
set obs 1
capture gen int count = "abc"
// Stata reports documented return code r(109): type mismatch
display "error code: r(" _rc ")"
assert _rc == 109
