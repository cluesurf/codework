--!strict
type Node = { label: string }

local weakBox: { target: Node? } = setmetatable({}, { __mode = "v" }) :: any

local function upgrade(box: { target: Node? }): Node?
  return box.target
end

local strongNode: Node? = { label = "cache" }
weakBox.target = strongNode

local alive = upgrade(weakBox)
if alive ~= nil then
  assert(alive.label == "cache")
  print(alive.label)
end

-- Clearing the last strong reference allows Luau's incremental GC to reclaim it.
strongNode = nil
print(collectgarbage("count") > 0, upgrade(weakBox))
