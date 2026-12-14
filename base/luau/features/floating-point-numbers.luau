--!strict
local function circleArea(radius: number): number
  return 3.141592653589793 * radius * radius
end

local function isNaN(value: number): boolean
  return value ~= value
end

local area = circleArea(2.5)
local infinity = 1.0 / 0.0
local indeterminate = 0.0 / 0.0

assert(infinity == math.huge)
assert(isNaN(indeterminate))
print(area, infinity, isNaN(indeterminate))
