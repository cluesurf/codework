; Null-terminated string literal with escaped quote and newline
.section .rodata
.global greeting
greeting:
    .asciz "Hello, \"world\"\n"

.text
.global greeting_ptr
greeting_ptr:
    ldi r24, lo8(greeting)
    ldi r25, hi8(greeting)
    ret
