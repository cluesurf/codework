; Assemble and link directly: msp430-elf-as hello.s -o hello.o && msp430-elf-ld hello.o -o hello.elf
.section .rodata
msg:
    .asciz "Hello, Ada!\n"

.section .text
.global _start
_start:
    mov.w #0x5A80, &0x0120     ; stop watchdog timer
    mov.w #msg, r12
    call #puts
halt:
    jmp halt
