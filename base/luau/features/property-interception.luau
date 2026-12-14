--!strict
local target: { [string]: string } = { host = "db" }
local accessedKeys: { string } = {}

local proxy: { [string]: string } = setmetatable({}, {
  __index = function(_self: any, key: string): string
    table.insert(accessedKeys, key)
    local value = target[key]
    if value ~= nil then
      return value
    end
    return `missing:{key}`
  end,
}) :: any

local hostValue = proxy.host
local portValue = proxy.port
assert(hostValue == "db" and portValue == "missing:port")
assert(#accessedKeys == 2 and accessedKeys[1] == "host" and accessedKeys[2] == "port")
print(hostValue, portValue)
print(table.concat(accessedKeys, ", "))
