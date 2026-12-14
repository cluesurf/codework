# Assemble without timestamps or path debug info:
# mips-linux-gnu-as -mips32r2 -o hello.o hello.s
# mips-linux-gnu-ld --build-id=none -o hello hello.o
.set noreorder
.section .rodata
hello_msg:
    .ascii "Hello, Ada!\n"

.section .text
.globl __start
__start:
    li $a0, 1
    la $a1, hello_msg
    li $a2, 12
    li $v0, 4004
    syscall
    li $a0, 0
    li $v0, 4001
    syscall
