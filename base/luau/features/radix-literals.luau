--!strict
-- Luau supports binary (0b) and hexadecimal (0x) literals natively;
-- base-8 octal values parse via tonumber(..., 8).
local binaryValue = 0b101010
local octalValue = assert(tonumber("52", 8))
local hexValue = 0x2A

assert(binaryValue == 42)
assert(octalValue == 42)
assert(hexValue == 42)
print(binaryValue, octalValue, hexValue)
