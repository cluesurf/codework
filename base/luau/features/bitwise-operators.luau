--!strict
local maskA = 0b1100
local maskB = 0b1010

local andValue = bit32.band(maskA, maskB)
local orValue = bit32.bor(maskA, maskB)
local xorValue = bit32.bxor(maskA, maskB)
local notValue = bit32.band(bit32.bnot(maskA), 0b1111)

assert(andValue == 0b1000)
assert(orValue == 0b1110)
assert(xorValue == 0b0110)
assert(notValue == 0b0011)
print(andValue, orValue, xorValue, notValue)
