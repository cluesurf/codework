local Vec2 = {}
Vec2.__index = Vec2

function Vec2.new(x, y)
  return setmetatable({ x = x, y = y }, Vec2)
end

function Vec2.__add(left, right)
  return Vec2.new(left.x + right.x, left.y + right.y)
end

local sum = Vec2.new(1, 2) + Vec2.new(3, 4)
print(sum.x, sum.y)
