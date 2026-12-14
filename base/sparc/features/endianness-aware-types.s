! Explicit big-endian store via ASI_PRIMARY (0x80) -> [0x1F, 0x90]
.section ".data"
network_header:
    .byte 0x1F, 0x90

.section ".text"
.global store_and_read_be16
store_and_read_be16:
    sethi %hi(network_header), %o2
    or %o2, %lo(network_header), %o2
    mov 0x1F90, %o3
    stha %o3, [%o2] 0x80
    ldub [%o2], %o0
    retl
    ldub [%o2 + 1], %o1
