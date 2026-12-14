--!strict
local Vec2Metatable = {}

type Vec2 = typeof(setmetatable({} :: { x: number, y: number }, Vec2Metatable))

local function Vec2(x: number, y: number): Vec2
  return setmetatable({ x = x, y = y }, Vec2Metatable)
end

function Vec2Metatable.__add(left: Vec2, right: Vec2): Vec2
  return Vec2(left.x + right.x, left.y + right.y)
end

function Vec2Metatable.__tostring(self: Vec2): string
  return `Vec2({self.x}, {self.y})`
end

local combined = Vec2(1, 2) + Vec2(3, 4)
assert(combined.x == 4 and combined.y == 6)
print(combined)
