// Build reproducibly: as --no-execstack -o hello.o hello.s && ld --build-id=none -o hello hello.o
.rodata
msg: .ascii "Hello, Ada!\n"
.equ msg_len, . - msg
.text
.global _start
_start:
    mov x0, #1
    adr x1, msg
    mov x2, #msg_len
    mov x8, #64
    svc #0
    mov x0, #0
    mov x8, #93
    svc #0
