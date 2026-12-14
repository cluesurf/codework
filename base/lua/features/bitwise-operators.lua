local mask_a = tonumber("1100", 2)
local mask_b = tonumber("1010", 2)

local bitwise_and = mask_a & mask_b
local bitwise_or = mask_a | mask_b
local bitwise_xor = mask_a ~ mask_b
local bitwise_not_4bit = (~mask_a) & 0xF

print(bitwise_and)
print(bitwise_or)
print(bitwise_xor)
print(bitwise_not_4bit)
