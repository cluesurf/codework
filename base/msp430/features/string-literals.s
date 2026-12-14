; Quoted string literal with escaped quote and newline
.section .rodata
greeting:
    .asciz "Hello, \"world\"\n"

.section .text
.global greeting_length
greeting_length:
    mov.w #greeting, r13
    clr.w r12
count_loop:
    tst.b 0(r13)
    jz count_done
    inc.w r12
    inc.w r13
    jmp count_loop
count_done:
    ret
