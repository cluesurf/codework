def fib(n)
  a, b = 0, 1
  Array.new(n) { v = a; a, b = b, a + b; v }
end

def fact(n)
  n <= 1 ? 1 : n * fact(n - 1)
end

puts "Hello, World! - Rayyan Anwar"
puts "Fibonacci(10): #{fib(10).join(' ')}"
puts "Factorial(5): #{fact(5)}"
