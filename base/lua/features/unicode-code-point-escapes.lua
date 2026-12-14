local badge = "\u{03BB} \u{1F680}"
local scalars = {}

for _, code_point in utf8.codes(badge) do
  scalars[#scalars + 1] = string.format("0x%04X", code_point)
end

print(badge)
print(table.concat(scalars, ", "))
