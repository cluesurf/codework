.section .rodata
msg:
    .ascii "Hello, Ada!\n"

.section .text
.globl _start
_start:
    li a0, 1              # fd = stdout
    la a1, msg
    li a2, 12             # byte length
    li a7, 64             # Linux RV64 sys_write
    ecall

    li a0, 0              # exit status 0
    li a7, 93             # Linux RV64 sys_exit
    ecall
