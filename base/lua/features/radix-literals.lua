-- Lua supports hexadecimal literals (0x) natively and base 2..36 via tonumber
local hex_value = 0x2A
local binary_value = tonumber("101010", 2)
local octal_value = tonumber("52", 8)

assert(hex_value == 42)
assert(binary_value == 42)
assert(octal_value == 42)

print(binary_value, octal_value, hex_value)
