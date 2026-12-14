local leftShift = 3 << 2;
local arithRight = -16 >> 2;
local logicRight = (-16 & 0xFFFFFFFF) >>> 2;
print(leftShift + ", " + arithRight + ", " + logicRight + "\n");
