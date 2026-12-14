--!strict
local function toSigned32(unsignedValue: number): number
  if unsignedValue >= 0x8000_0000 then
    return unsignedValue - 0x1_0000_0000
  end
  return unsignedValue
end

local leftShifted = bit32.lshift(3, 2)
local arithmeticRight = toSigned32(bit32.arshift(-16, 2))
local logicalRight = bit32.rshift(-16, 2)

assert(leftShifted == 12)
assert(arithmeticRight == -4)
assert(logicalRight == 1073741820)
print(leftShifted, arithmeticRight, logicalRight)
