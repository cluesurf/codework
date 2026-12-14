--!strict
type Point2D = {
  x: number,
  y: number,
}

local function sumPoint(point: Point2D): number
  return point.x + point.y
end

local result = sumPoint({ x = 3, y = 4 })
assert(result == 7)
-- sumPoint({ x = 3, y = 4, z = 5 }) -- Type error: excess property 'z' on Point2D
print(result)
