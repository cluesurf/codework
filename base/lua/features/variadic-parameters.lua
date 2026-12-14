local function sum_all(...)
  local values = { ... }
  local total = 0
  for _, value in ipairs(values) do
    total = total + value
  end
  return total
end

print(sum_all(1, 2, 3, 4))
print(sum_all())
