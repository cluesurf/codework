--!strict
local function describeAny(value: unknown): string
  if type(value) == "number" then
    return tostring(value)
  elseif type(value) == "string" then
    return value
  elseif type(value) == "boolean" then
    return if value then "true" else "false"
  end
  return type(value)
end

print(describeAny(42))
print(describeAny("ok"))
print(describeAny(true))
