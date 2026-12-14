import System

leftShift = 3 << 2
arithmeticRight = -16 >> 2

# Logical unsigned right shift uses uint (System.UInt32).
unsignedBits = BitConverter.ToUInt32(BitConverter.GetBytes(-16), 0)
logicalRight = unsignedBits >> 2

print("3 << 2 = $(leftShift)")             # 12
print("-16 >> 2 = $(arithmeticRight)")     # -4
print("uint(-16) >> 2 = $(logicalRight)")  # 1073741820
