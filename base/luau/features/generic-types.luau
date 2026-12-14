--!strict
local function firstOrDefault<T>(items: { T }, fallback: T): T
  if #items > 0 then
    return items[1]
  end
  return fallback
end

local firstNumber = firstOrDefault({ 10, 20 }, 0)
local firstString = firstOrDefault({}, "none")
assert(firstNumber == 10 and firstString == "none")
print(firstNumber, firstString)
