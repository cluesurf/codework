! Deterministic SPARC ELF source with fixed .file and zero timestamps
.file "hello.s"
.section ".rodata"
msg:
    .ascii "Hello, Ada!\n"
    .equ msg_len, . - msg

.section ".text"
.global _start
_start:
    mov 4, %g1
    mov 1, %o0
    sethi %hi(msg), %o1
    or %o1, %lo(msg), %o1
    mov msg_len, %o2
    ta 0x10
    mov 1, %g1
    clr %o0
    ta 0x10
