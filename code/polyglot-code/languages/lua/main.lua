local function fact(n)
  if n <= 1 then return 1 end
  return n * fact(n - 1)
end

print("Hello, World! - Rayyan Anwar")
local a, b, out = 0, 1, {}
for _ = 1, 10 do
  out[#out + 1] = a
  a, b = b, a + b
end
print("Fibonacci(10): " .. table.concat(out, " "))
print("Factorial(5): " .. fact(5))
