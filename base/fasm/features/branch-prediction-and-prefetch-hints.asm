format ELF64
public sum_non_zero

section '.text' executable
; rdi = int64 *items, rsi = count -> hot non-zero path falls through with prefetch
sum_non_zero:
    xor eax, eax
    xor ecx, ecx
.loop:
    cmp rcx, rsi
    jge .done
    prefetcht0 [rdi + rcx * 8 + 64] ; prefetch items[i + 8]
    mov rdx, qword [rdi + rcx * 8]
    test rdx, rdx
    jz .skip_zero
    add rax, rdx
.skip_zero:
    inc rcx
    jmp .loop
.done:
    ret
