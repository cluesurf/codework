.section .tbss, "awT", @nobits
.balign 4
tls_counter:
    .word 0
.text
.global add_tls_counter
// Increments current thread's counter by w0 and returns updated value
add_tls_counter:
    mrs x1, tpidr_el0
    add x1, x1, :tprel_hi12:tls_counter
    add x1, x1, :tprel_lo12_nc:tls_counter
    ldr w2, [x1]
    add w2, w2, w0
    str w2, [x1]
    mov w0, w2
    ret
