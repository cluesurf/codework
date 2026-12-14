module [sum_pair, unwrap_or_zero]

sum_pair : (I64, I64) -> I64
sum_pair = |pair|
    # Irrefutable tuple destructuring is accepted in a direct binding.
    (x, y) = pair
    x + y

unwrap_or_zero : [Some I64, None] -> I64
unwrap_or_zero = |opt|
    # Refutable binding `Some(v) = opt` is rejected statically; use `when`.
    when opt is
        Some(v) -> v
        None -> 0

expect sum_pair((2, 5)) == 7
expect unwrap_or_zero(Some(9)) == 9
expect unwrap_or_zero(None) == 0
