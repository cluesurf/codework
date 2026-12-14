local left_shifted = 3 << 2
-- Lua's >> is a logical unsigned shift; floor division by 2^n performs arithmetic right shift
local arithmetic_right = (-16) // (1 << 2)
local logical_right_32 = ((-16) & 0xFFFFFFFF) >> 2

print(left_shifted)
print(arithmetic_right)
print(logical_right_32)
