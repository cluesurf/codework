@ Assemble and link natively: arm-linux-gnueabihf-as hello.s -o hello.o && arm-linux-gnueabihf-ld hello.o -o hello
.syntax unified
.text
.global _start
_start:
    mov r0, #1          @ stdout
    ldr r1, =msg
    mov r2, #12
    mov r7, #4          @ sys_write
    svc #0
    mov r0, #0
    mov r7, #1          @ sys_exit
    svc #0
.section .rodata
msg:
    .ascii "Hello, Ada!\n"
