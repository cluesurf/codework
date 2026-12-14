module [base, add_base, call_with_local_base]

base : I64
base = 10

add_base : I64 -> I64
add_base = |x| x + base

# `add_base` resolves `base` from its defining scope (10), not the caller's 100.
call_with_local_base : {} -> (I64, I64)
call_with_local_base = |{}|
    when 100 is
        base -> (add_base(5), base)

expect call_with_local_base({}) == (15, 100)
