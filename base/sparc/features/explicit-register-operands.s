! Add argument registers %o0 and %o1 directly into return register %o0
.global add_registers
add_registers:
    retl
    add %o0, %o1, %o0
