.text
.global add_registers
// Adds x0 and x1 directly into return register x0
add_registers:
    add x0, x0, x1
    ret
