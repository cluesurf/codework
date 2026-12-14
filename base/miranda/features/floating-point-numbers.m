|| Floating-point num values use IEEE-754 double precision
circle_area :: num -> num
circle_area radius = 3.141592653589793 * radius * radius

area_sample :: num
area_sample = circle_area 2.5

|| Miranda traps floating division by zero at runtime instead of returning Inf/NaN
safe_ratio :: num -> num -> [char]
safe_ratio a 0.0 = "indeterminate", if a = 0.0
                 = "overflow",      otherwise
safe_ratio a b   = shownum (a / b)
