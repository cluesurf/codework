.set noreorder
.section .rodata
msg:
    .ascii "Hello, Ada!\n"

.section .text
.globl __start
__start:
    li $a0, 1              # fd = stdout
    la $a1, msg
    li $a2, 12             # byte length
    li $v0, 4004           # Linux MIPS O32 sys_write
    syscall

    li $a0, 0
    li $v0, 4001           # Linux MIPS O32 sys_exit
    syscall
