// Bare-metal object: zero libc, OS syscalls, or allocator linkage
.text
.global add_mmio
// add_mmio(w0 = a, w1 = b) -> w0 = a + b
add_mmio:
    add w0, w0, w1
    ret
