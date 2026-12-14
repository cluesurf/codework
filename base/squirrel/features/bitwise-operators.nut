local maskA = 0x0C;
local maskB = 0x0A;
local bitAnd = maskA & maskB;
local bitOr = maskA | maskB;
local bitXor = maskA ^ maskB;
local bitNot = (~maskA) & 0x0F;
print(bitAnd + ", " + bitOr + ", " + bitXor + ", " + bitNot + "\n");
