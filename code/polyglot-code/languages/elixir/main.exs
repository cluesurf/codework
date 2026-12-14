defmodule Demo do
  def fact(n) when n <= 1, do: 1
  def fact(n), do: n * fact(n - 1)

  def fib(n) do
    Stream.unfold({0, 1}, fn {a, b} -> {a, {b, a + b}} end) |> Enum.take(n)
  end
end

IO.puts("Hello, World! - Rayyan Anwar")
IO.puts("Fibonacci(10): " <> Enum.join(Demo.fib(10), " "))
IO.puts("Factorial(5): #{Demo.fact(5)}")
