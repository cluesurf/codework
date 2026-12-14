--!strict
type Shape =
  { kind: "circle", radius: number }
  | { kind: "rectangle", width: number, height: number }

local function area(shape: Shape): number
  if shape.kind == "circle" then
    return math.pi * shape.radius * shape.radius
  else
    return shape.width * shape.height
  end
end

print(area({ kind = "circle", radius = 2.0 }))
print(area({ kind = "rectangle", width = 3.0, height = 4.0 }))
