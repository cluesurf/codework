--!strict
local function formatId(id: number | string): string
  if type(id) == "number" then
    return `#{id}`
  end
  return `@{id}`
end

assert(formatId(42) == "#42")
assert(formatId("ada") == "@ada")
print(formatId(42), formatId("ada"))
