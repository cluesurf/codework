--!strict
local badge = "\u{03BB} \u{1F680}"

local scalars: { number } = {}
for _, codePoint in utf8.codes(badge) do
  table.insert(scalars, codePoint)
end

assert(scalars[1] == 0x03BB and scalars[2] == 0x0020 and scalars[3] == 0x1F680)
print(badge)
print(string.format("0x%04X 0x%04X 0x%05X", scalars[1], scalars[2], scalars[3]))
