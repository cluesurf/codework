--!strict
local function sumPair(a: number, b: number): number
  local left = a + 1
  local right = b + 1
  return left + right
end

-- Semicolons are optional statement terminators in Luau.
local checkWithTerminators = 0;
checkWithTerminators = sumPair(3, 4);
assert(checkWithTerminators == 9)

print(sumPair(3, 4))
print(sumPair(0, 0))
