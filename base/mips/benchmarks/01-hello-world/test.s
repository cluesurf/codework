.set noreorder

.section .text
.globl __start
.type __start, @function
__start:
    jal hello_message
    nop
    move $a1, $v0
    move $a2, $v1
    li $a0, 1
    li $v0, 4004
    syscall

    li $a0, 0
    li $v0, 4001
    syscall
.size __start, .-__start
