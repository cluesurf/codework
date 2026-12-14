--!strict
local value = "42"
local value = assert(tonumber(value))
local value = value * 2

assert(value == 84)
print(value)
