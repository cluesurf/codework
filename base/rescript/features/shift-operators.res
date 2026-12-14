let leftShift = 3 << 2
let arithmeticRight = -16 >> 2
let logicalRight = -16 >>> 2

assert(leftShift == 12)
assert(arithmeticRight == -4)
assert(logicalRight == 1073741820)
Console.log((leftShift, arithmeticRight, logicalRight))
