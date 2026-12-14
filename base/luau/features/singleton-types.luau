--!strict
local readyTag: "ready" = "ready"

local function acceptOnlyReady(tag: typeof(readyTag)): boolean
  return tag == "ready"
end

assert(acceptOnlyReady(readyTag) == true)
-- acceptOnlyReady("pending") -- Type error: '"pending"' is not '"ready"'
print(acceptOnlyReady(readyTag))
