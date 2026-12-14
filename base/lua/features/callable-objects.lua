local LinearScale = {}
LinearScale.__index = LinearScale

function LinearScale.new(factor, offset)
  return setmetatable({ factor = factor, offset = offset }, LinearScale)
end

function LinearScale:__call(input)
  return self.factor * input + self.offset
end

local scale = LinearScale.new(3, 2)
print(scale(5))
print(scale(0))
