--!strict
type Direction = "north" | "south" | "east" | "west"

local function step(direction: Direction): (number, number)
  if direction == "north" then
    return 0, 1
  elseif direction == "south" then
    return 0, -1
  elseif direction == "east" then
    return 1, 0
  else
    return -1, 0
  end
end

local dx, dy = step("north")
assert(dx == 0 and dy == 1)
-- step("nort") -- Type error: '"nort"' is not assignable to Direction
print(dx, dy)
