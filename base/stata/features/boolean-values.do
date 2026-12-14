local is_ready = 1
local has_error = 0

local can_run = (`is_ready' & !`has_error')
local blocked = (!`is_ready' | `has_error')
// Stata booleans are numeric 0/1; nonzero integers test true
local int_as_bool = (1 & `is_ready')
display `can_run' " " `blocked' " " `int_as_bool'
