--!strict
local function makeAdder(offset: number): (number) -> number
  local capturedOffset = offset
  return function(value: number): number
    return value + capturedOffset
  end
end

local addSeven = makeAdder(7)
local addTen = makeAdder(10)

assert(addSeven(5) == 12)
assert(addTen(5) == 15)
print(addSeven(5), addTen(5))
