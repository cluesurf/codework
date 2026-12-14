# Assemble without timestamps or path debug info:
# riscv64-linux-gnu-as --no-pad-sections -o hello.o hello.s
# riscv64-linux-gnu-ld --build-id=none -o hello hello.o
.section .rodata
hello_msg:
    .ascii "Hello, Ada!\n"

.section .text
.globl _start
_start:
    li a0, 1
    la a1, hello_msg
    li a2, 12
    li a7, 64
    ecall
    li a0, 0
    li a7, 93
    ecall
