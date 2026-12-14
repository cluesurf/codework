--!strict
local base = 10

local function addBase(x: number): number
  return x + base
end

local function invokeFromShadowedScope(): number
  local base = 100
  local _ = base
  return addBase(5)
end

local result = invokeFromShadowedScope()
assert(result == 15)
print(result)
