--!strict
local function measure(value: string | number): number
  if type(value) == "string" then
    return #value
  end
  return value
end

assert(measure("ada") == 3)
assert(measure(42) == 42)
print(measure("ada"), measure(42))
