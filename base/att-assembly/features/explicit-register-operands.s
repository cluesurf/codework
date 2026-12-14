.section .text
.globl add_registers
add_registers:
    movq %rdi, %rax             # first argument register
    addq %rsi, %rax             # add second argument register into return register
    ret
