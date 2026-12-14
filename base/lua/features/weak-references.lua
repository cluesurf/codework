local weak_box = setmetatable({}, { __mode = "v" })

local function upgrade(box)
  return box.target
end

local strong_node = { label = "cache" }
weak_box.target = strong_node
print(upgrade(weak_box).label)

strong_node = nil
collectgarbage("collect")
print(upgrade(weak_box))
