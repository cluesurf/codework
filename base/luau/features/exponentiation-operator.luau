--!strict
local rightAssoc = 2 ^ 3 ^ 2
local negatedPower = -2 ^ 2
local baseNegated = (-2) ^ 2
local power = 3 ^ 4

assert(rightAssoc == 512)
assert(negatedPower == -4)
assert(baseNegated == 4)
assert(power == 81)
print(rightAssoc, negatedPower, baseNegated, power)
