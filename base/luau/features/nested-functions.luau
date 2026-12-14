--!strict
local function hypotenuse(width: number, height: number): number
  local function square(value: number): number
    return value * value
  end
  return math.sqrt(square(width) + square(height))
end

assert(hypotenuse(3.0, 4.0) == 5.0)
assert(hypotenuse(5.0, 12.0) == 13.0)
print(hypotenuse(3.0, 4.0), hypotenuse(5.0, 12.0))
