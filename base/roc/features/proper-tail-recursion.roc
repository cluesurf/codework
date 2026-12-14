module [sum_to]

sum_to : U64, U64 -> U64
sum_to = |n, acc|
    if n == 0 then
        acc
    else
        sum_to(n - 1, acc + n)

expect sum_to(100_000, 0) == 5_000_050_000
