local function count_digits(n)
  local digits = 0
  repeat
    n = n // 10
    digits = digits + 1
  until n == 0
  return digits
end

print(count_digits(0))
print(count_digits(4096))
