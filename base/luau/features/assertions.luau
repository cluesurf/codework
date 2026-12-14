--!strict
local function positiveRatio(numerator: number, denominator: number): number
  assert(denominator > 0, "denominator must be positive")
  return numerator / denominator
end

print(positiveRatio(10, 2))
local ok, message = pcall(positiveRatio, 10, 0)
print(ok, message)
