--!strict
type Point2D = { number }

local function manhattan(point: Point2D): number
  return math.abs(point[1]) + math.abs(point[2])
end

local coordinates: { number } = { 3.0, 4.0 }
local distance = manhattan(coordinates)
assert(distance == 7.0)
print(distance)
