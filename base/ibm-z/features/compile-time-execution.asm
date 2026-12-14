.macro EMIT_FACT n, acc=1
.if \n <= 1
    .quad \acc
.else
    EMIT_FACT (\n - 1), (\acc * \n)
.endif
.endm
.section .rodata
fact6_table:
    EMIT_FACT 6          # Emits .quad 720 at assembly time
.section .text
.globl getFact6
getFact6:
    larl %r1, fact6_table
    lg %r2, 0(%r1)
    br %r14
