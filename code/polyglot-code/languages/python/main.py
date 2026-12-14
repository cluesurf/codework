def fib(n):
    a, b, out = 0, 1, []
    for _ in range(n):
        out.append(a)
        a, b = b, a + b
    return out

def fact(n):
    return 1 if n <= 1 else n * fact(n - 1)

print("Hello, World! - Rayyan Anwar")
print("Fibonacci(10):", " ".join(map(str, fib(10))))
print("Factorial(5):", fact(5))
