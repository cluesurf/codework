local address = [[
Line 1
Line 2]]

local lines = {}
for line in address:gmatch("[^\n]+") do
  lines[#lines + 1] = line
end

assert(#lines == 2)
print(#lines)
print(address)
