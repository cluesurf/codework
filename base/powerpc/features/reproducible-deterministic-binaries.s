# Fixed source identity with zero embedded timestamps or build paths
.file "hello.s"
.section .rodata
msg:
    .ascii "Hello, Ada!\n"
    .equ msg_len, . - msg

.section .text
.globl _start
_start:
    li 0, 4
    li 3, 1
    lis 4, msg@ha
    addi 4, 4, msg@l
    li 5, msg_len
    sc
    li 0, 1
    li 3, 0
    sc
