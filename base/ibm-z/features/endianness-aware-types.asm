.section .rodata
NetworkHeader:
    .short 0x1F90        # IBM Z big-endian 16-bit port 8080: [0x1F, 0x90]
.section .text
.globl readPortBytes
readPortBytes:
    larl %r1, NetworkHeader
    llgc %r2, 0(%r1)     # byte0 = 0x1F
    llgc %r3, 1(%r1)     # byte1 = 0x90
    br %r14
