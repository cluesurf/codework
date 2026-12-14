function fib(n)
    a, b = 0, 1
    out = Int[]
    for _ in 1:n
        push!(out, a)
        a, b = b, a + b
    end
    out
end

fact(n) = n <= 1 ? 1 : n * fact(n - 1)

println("Hello, World! - Rayyan Anwar")
println("Fibonacci(10): ", join(fib(10), " "))
println("Factorial(5): ", fact(5))
