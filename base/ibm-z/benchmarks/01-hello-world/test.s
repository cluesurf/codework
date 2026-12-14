.section .text
.globl _start
.type _start, @function
_start:
    aghi %r15, -160
    brasl %r14, hello_message
    lgr %r4, %r3
    lgr %r3, %r2
    lghi %r2, 1
    lghi %r1, 4
    svc 0

    lghi %r2, 0
    lghi %r1, 1
    svc 0
.size _start, .-_start
