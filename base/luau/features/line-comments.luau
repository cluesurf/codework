--!strict
-- Doubles the input number while ignoring comment text through each newline.
local function doubleValue(n: number): number
  return n * 2 -- multiply by 2
end

print(doubleValue(6))
print(doubleValue(-3))
