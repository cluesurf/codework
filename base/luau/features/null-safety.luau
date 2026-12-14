--!strict
local function findCity(code: string): string?
  if code == "BKY" then
    return "Berkeley"
  end
  return nil
end

local function cityOrUnknown(code: string): string
  local city = findCity(code)
  if city ~= nil then
    return city
  end
  return "unknown"
end

assert(cityOrUnknown("BKY") == "Berkeley")
assert(cityOrUnknown("ZZZ") == "unknown")
print(cityOrUnknown("BKY"), cityOrUnknown("ZZZ"))
