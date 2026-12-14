module [safe_divides, skip_right_branch]

safe_divides : I64, I64 -> Bool
safe_divides = |divisor, dividend|
    divisor != 0 && (dividend % divisor == 0)

probe_crash : {} -> Bool
probe_crash = |{}|
    crash "right operand must not run when left operand is Bool.true"

skip_right_branch : Bool
skip_right_branch = Bool.true || probe_crash({})

expect safe_divides(0, 10) == Bool.false
expect safe_divides(5, 10) == Bool.true
expect skip_right_branch == Bool.true
