! Hardware bit ops on %o0 (0x000000F5): popcount=6, clz=24, rotl4=0xF50
.global inspect_bits
inspect_bits:
    popc %o0, %o1
    lzcnt %o0, %o2
    sub %o2, 32, %o2
    sll %o0, 4, %o3
    srl %o0, 28, %o4
    or %o3, %o4, %o3
    retl
    mov %o1, %o0
