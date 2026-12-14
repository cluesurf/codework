local function sum_to(n, accumulator)
  if n == 0 then
    return accumulator
  end
  return sum_to(n - 1, accumulator + n)
end

print(sum_to(100000, 0))
