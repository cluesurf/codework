--!strict
local function sumView(memoryBuffer: buffer): number
  local total = 0
  local byteLength = buffer.len(memoryBuffer)
  for offset = 0, byteLength - 8, 8 do
    total += buffer.readf64(memoryBuffer, offset)
  end
  return total
end

local samples = { 1.5, 2.5, 3.0, 4.0 }
local view = buffer.create(#samples * 8)
for index, value in samples do
  buffer.writef64(view, (index - 1) * 8, value)
end

local total = sumView(view)
assert(total == 11.0)
print(total)
