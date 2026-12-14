--!strict
local nickname: string? = nil

local function displayName(value: string?): string
  if value == nil then
    return "guest"
  end
  return value
end

assert(displayName(nickname) == "guest")
assert(displayName("Ada") == "Ada")
assert(displayName("") == "")
print(displayName(nickname), displayName("Ada"))
