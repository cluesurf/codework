local function hypotenuse(width, height)
  local function square(value)
    return value * value
  end
  return math.sqrt(square(width) + square(height))
end

print(hypotenuse(3.0, 4.0))
print(hypotenuse(5.0, 12.0))
