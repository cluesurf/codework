! Quoted string literal with escaped quotes and newline
.section ".rodata"
.global greeting
greeting:
    .asciz "Hello, \"world\"\n"

.section ".text"
.global get_greeting
get_greeting:
    sethi %hi(greeting), %o0
    retl
    or %o0, %lo(greeting), %o0
