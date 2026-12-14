local function circle_area(radius)
  return 3.141592653589793 * radius * radius
end

local area = circle_area(2.5)
local infinity = 1.0 / 0.0
local not_a_number = 0.0 / 0.0
local is_nan = (not_a_number ~= not_a_number)

print(string.format("%.15f", area))
print(infinity)
print(is_nan)
