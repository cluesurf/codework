-- Format deterministically into canonical Lua style: stylua main.lua
local function greet(name)
  return "Hello, " .. name .. "!"
end

print(greet("Ada"))
