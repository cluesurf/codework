# Build reproducibly: s390x-linux-gnu-as --no-pad-sections -o hello.o && s390x-linux-gnu-ld --build-id=none -o hello hello.o
.section .rodata
msg:
    .ascii "Hello, Ada!\n"
    .equ msg_len, . - msg
.section .text
.globl _start
_start:
    lghi %r1, 4
    lghi %r2, 1
    larl %r3, msg
    lghi %r4, msg_len
    svc 0
    lghi %r1, 1
    lghi %r2, 0
    svc 0
