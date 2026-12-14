--!strict
local LinearScaleMetatable = {}

type LinearScale = typeof(setmetatable(
  {} :: { factor: number, offset: number },
  LinearScaleMetatable
))

function LinearScaleMetatable.__call(self: LinearScale, input: number): number
  return self.factor * input + self.offset
end

local function LinearScale(factor: number, offset: number): LinearScale
  return setmetatable({ factor = factor, offset = offset }, LinearScaleMetatable)
end

local scale = LinearScale(3, 2)
assert(scale(5) == 17 and scale(0) == 2)
print(scale(5), scale(0))
