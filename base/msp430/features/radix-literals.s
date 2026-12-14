; Integer 42 in binary, octal (leading 0), and hexadecimal
.section .text
.global verify_radix
verify_radix:
    mov.w #0b101010, r12       ; binary 42
    mov.w #052, r13            ; octal 42
    mov.w #0x2A, r14           ; hexadecimal 42
    cmp.w r12, r13
    jne not_equal
    cmp.w r12, r14
    jne not_equal
    mov.w #1, r12              ; all three equal 42
    ret
not_equal:
    clr.w r12
    ret
