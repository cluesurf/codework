func fact(_ n: Int) -> Int { n <= 1 ? 1 : n * fact(n - 1) }

print("Hello, World! - Rayyan Anwar")
var a = 0, b = 1
var out: [String] = []
for _ in 0..<10 {
    out.append(String(a))
    (a, b) = (b, a + b)
}
print("Fibonacci(10): " + out.joined(separator: " "))
print("Factorial(5): \(fact(5))")
