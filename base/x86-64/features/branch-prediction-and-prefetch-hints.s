section .text
    global sumNonZero

; rdi = int64_t *items, rsi = size_t len
sumNonZero:
    xor eax, eax
    xor rcx, rcx
.loop:
    cmp rcx, rsi
    jae .done
    prefetcht0 [rdi + rcx*8 + 64]   ; read prefetch hint for items[i + 8]
    mov rdx, [rdi + rcx*8]
    test rdx, rdx
    jz .skip                        ; cold branch; non-zero falls through
    add rax, rdx
.skip:
    inc rcx
    jmp .loop
.done:
    ret
