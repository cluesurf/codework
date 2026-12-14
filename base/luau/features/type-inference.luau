--!strict
local items = { 1, 2, 3 }
local doubled = {}

for _, value in items do
  table.insert(doubled, value * 2)
end

local sum = 0
for _, value in doubled do
  sum += value
end

assert(sum == 12)
print(sum)
