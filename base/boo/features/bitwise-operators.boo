import System

maskA = Convert.ToInt32("1100", 2)
maskB = Convert.ToInt32("1010", 2)

bitAnd = maskA & maskB
bitOr = maskA | maskB
bitXor = maskA ^ maskB
bitNot = (~maskA) & 0x0F

print("and=$(bitAnd), or=$(bitOr), xor=$(bitXor), not4=$(bitNot)")  # 8, 14, 6, 3
