module [swap_and_scale]

# Roc pairs strict value semantics with opportunistic in-place mutation:
# uniquely owned values (refcount == 1) update in place with zero aliasing bugs.
swap_and_scale : (I64, I64), I64 -> (I64, I64)
swap_and_scale = |(left, right), factor|
    (right * factor, left * factor)

expect swap_and_scale((2, 5), 10) == (50, 20)
