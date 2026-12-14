! Isolate two address spaces via SPARC V9 ASIs: 0x80 (primary) and 0x81 (secondary)
.global read_isolated_memories
read_isolated_memories:
    mov 0x11, %o2
    mov 0x22, %o3
    stba %o2, [%g0] 0x80
    stba %o3, [%g0] 0x81
    lduba [%g0] 0x80, %o0
    retl
    lduba [%g0] 0x81, %o1
