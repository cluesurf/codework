--!strict
local function parsePositive(text: string): number
  local value = tonumber(text)
  if value == nil or value <= 0 then
    error(`Expected a positive number, got "{text}"`)
  end
  return value
end

local function safePositive(text: string): number
  local ok, result = pcall(parsePositive, text)
  if ok and type(result) == "number" then
    return result
  end
  return 0
end

assert(safePositive("12") == 12)
assert(safePositive("-4") == 0)
print(safePositive("12"), safePositive("-4"))
