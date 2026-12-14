local function positive_ratio(numerator, denominator)
  assert(denominator > 0, "denominator must be positive")
  return numerator / denominator
end

print(positive_ratio(10, 2))
local ok, message = pcall(positive_ratio, 10, 0)
assert(not ok)
print(message)
