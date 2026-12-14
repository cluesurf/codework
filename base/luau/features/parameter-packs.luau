--!strict
local function countTypes<Ts...>(...: Ts...): number
  return select("#", ...)
end

assert(countTypes(1, "a", true) == 3)
assert(countTypes() == 0)
print(countTypes(1, "a", true), countTypes())
