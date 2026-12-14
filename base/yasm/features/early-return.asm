BITS 64
section .text
global first_even
first_even:
    xor rcx, rcx
.loop:
    cmp rcx, rsi
    jge .not_found
    mov rax, [rdi + rcx*8]
    test rax, 1
    jz .found
    inc rcx
    jmp .loop
.found:
    ret
.not_found:
    mov rax, -1
    ret
