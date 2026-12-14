module [compute_factorial]

compute_factorial : U64 -> U64
compute_factorial = |input|
    factorial = |n|
        if n <= 1 then
            1
        else
            n * factorial(n - 1)
    factorial(input)

expect compute_factorial(5) == 120
expect compute_factorial(0) == 1
