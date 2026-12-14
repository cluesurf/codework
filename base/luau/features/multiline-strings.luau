--!strict
local address = [[
Line 1
Line 2]]

local lines = string.split(address, "\n")
assert(#lines == 2)
assert(lines[1] == "Line 1" and lines[2] == "Line 2")

print(address)
print(#lines)
