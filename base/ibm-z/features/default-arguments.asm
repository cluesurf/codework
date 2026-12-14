.macro GREET name, punctuation="!"
    .asciz "Hello, \name\punctuation"
.endm
.section .rodata
greet_default:
    GREET Ada
greet_custom:
    GREET Ada, "?"
.section .text
.globl getGreetings
getGreetings:
    larl %r2, greet_default
    larl %r3, greet_custom
    br %r14
