local ErrorValue = {}

local function make_error(code)
  return setmetatable({ code = code }, ErrorValue)
end

function ErrorValue.__add(left, right)
  return getmetatable(left) == ErrorValue and left or right
end

function ErrorValue:__tostring()
  return self.code
end

local function safe_divide(numerator, denominator)
  if denominator == 0 then
    return make_error("#DIV/0!")
  end
  return numerator / denominator
end

local function evaluate(divisor)
  return safe_divide(10, divisor) + 5
end

print(evaluate(5))
print(evaluate(0))
