local target = { host = "db" }
local accessed_keys = {}

local proxy = setmetatable({}, {
  __index = function(_, key)
    accessed_keys[#accessed_keys + 1] = key
    local value = target[key]
    if value ~= nil then
      return value
    end
    return "missing:" .. tostring(key)
  end,
})

print(proxy.host)
print(proxy.port)
print(table.concat(accessed_keys, ", "))
