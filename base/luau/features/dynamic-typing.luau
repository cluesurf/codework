--!nonstrict
local function dynamicSequence()
  local slot = 10
  local added = slot + 5
  slot = "ten"
  local length = #slot
  return added, length
end

local first, second = dynamicSequence()
assert(first == 15 and second == 3)
print(first, second)
