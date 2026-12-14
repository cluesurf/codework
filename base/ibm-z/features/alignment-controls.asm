.section .data
.balign 64
.globl CacheLineCounter
CacheLineCounter:
    .quad 0
.section .text
.globl checkAlignment
checkAlignment:
    larl %r2, CacheLineCounter
    nill %r2, 63         # Address mod 64 == 0
    br %r14
