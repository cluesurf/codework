BITS 64
section .text
global sum_non_zero
sum_non_zero:
    xor rax, rax
    xor rcx, rcx
.loop:
    cmp rcx, rsi
    jge .done
    prefetcht0 [rdi + rcx*8 + 64]
    mov rdx, [rdi + rcx*8]
    test rdx, rdx
    jz .skip
    add rax, rdx
.skip:
    inc rcx
    jmp .loop
.done:
    ret
