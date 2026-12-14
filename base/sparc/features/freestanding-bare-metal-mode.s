! Bare-metal object with zero OS, libc, or heap allocator linkage
.section ".text"
.global add_mmio
.type add_mmio, #function
add_mmio:
    retl
    add %o0, %o1, %o0
