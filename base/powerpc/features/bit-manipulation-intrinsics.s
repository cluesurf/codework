# Hardware bit ops on r3 (0x000000F5): popcount=6, clz=24, rotl4=0xF50
.globl inspect_bits
inspect_bits:
    popcntw 4, 3
    cntlzw  5, 3
    rotlwi  6, 3, 4
    mr 3, 4
    blr
