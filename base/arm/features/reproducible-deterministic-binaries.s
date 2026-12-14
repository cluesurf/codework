@ Deterministic assembly: SOURCE_DATE_EPOCH=0 arm-linux-gnueabihf-as --no-pad-sections -o hello.o hello.s
.syntax unified
.text
.global _start
_start:
    mov r0, #1
    ldr r1, =msg
    mov r2, #12
    mov r7, #4
    svc #0
    mov r0, #0
    mov r7, #1
    svc #0
.section .rodata
msg:
    .ascii "Hello, Ada!\n"
