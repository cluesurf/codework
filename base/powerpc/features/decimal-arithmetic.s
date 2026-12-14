# PowerPC hardware IEEE 754-2008 Decimal Floating-Point (DFP) instructions
# f1=0.1, f2=0.2, f3=0.3, f4=19.99, f5=3 -> exact decimal add/mul/compare
.globl decimal_ops
decimal_ops:
    dadd 6, 1, 2
    dmul 7, 4, 5
    dcmpu 0, 6, 3
    li 3, 0
    bne 1f
    li 3, 1
1:
    blr
