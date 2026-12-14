--!strict
local function addOne(value: number): number
  return value + 1
end

local function square(value: number): number
  return value * value
end

local function applyAll(operations: { (number) -> number }, initial: number): number
  local current = initial
  for _, operation in operations do
    current = operation(current)
  end
  return current
end

local result = applyAll({ addOne, square }, 3)
assert(result == 16)
print(result)
