--!strict
local function makeAdder(step: number): (number) -> number
  return function(value: number): number
    return value + step
  end
end

local addFive = makeAdder(5)
local addTen = makeAdder(10)

assert(addFive(7) == 12)
assert(addTen(3) == 13)
print(addFive(7), addTen(3))
