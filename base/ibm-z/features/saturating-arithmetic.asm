.globl saturatingU8
saturatingU8:
    lghi %r2, 250
    aghi %r2, 20
    cghi %r2, 255
    locghih %r2, 255     # u8(250) +| u8(20) = 255
    lghi %r3, 5
    aghi %r3, -12
    cghi %r3, 0
    locghil %r3, 0       # u8(5) -| u8(12) = 0
    br %r14
