-- LuaLS (lua-language-server) reports hover signature:
-- function greet(name: string) -> string
-- and resolves go-to-definition directly to greet below.

---@param name string
---@return string
local function greet(name)
  return "Hello, " .. name .. "!"
end

print(greet("Ada"))
