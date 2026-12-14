.globl inspectBits
inspectBits:
    # Input %r2 = 0x000000F5
    llgfr %r2, %r2
    popcnt %r3, %r2      # Popcount -> 6
    sllg %r0, %r2, 32    # Place 32-bit value in upper half
    flogr %r4, %r0       # Leading zeros in %r4 -> 24
    rll %r5, %r2, 4      # 32-bit rotate left by 4 -> 0x00000F50
    br %r14
