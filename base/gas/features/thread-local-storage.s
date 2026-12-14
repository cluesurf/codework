.section .tbss, "awT", @nobits
.balign 8
tls_counter:
    .zero 8

.text
.globl add_to_tls_counter
add_to_tls_counter:
    addq %rdi, %fs:tls_counter@tpoff
    movq %fs:tls_counter@tpoff, %rax
    ret
