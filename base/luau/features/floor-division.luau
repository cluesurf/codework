--!strict
local positiveFloor = 7 // 2
local negativeFloor = -7 // 2
local bothNegativeFloor = -7 // -2
local truncatedTowardZero = math.modf(-7 / 2)

assert(positiveFloor == 3)
assert(negativeFloor == -4)
assert(bothNegativeFloor == 3)
assert(truncatedTowardZero == -3)
print(positiveFloor, negativeFloor, bothNegativeFloor, truncatedTowardZero)
