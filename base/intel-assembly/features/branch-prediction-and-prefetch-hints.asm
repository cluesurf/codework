; rdi = int64_t *items, rsi = count
sumNonZero:
    xor eax, eax
    xor rcx, rcx
.loop:
    cmp rcx, rsi
    jge .done
    prefetcht0 [rdi + rcx*8 + 64]   ; prefetch items[i + 8] into L1 cache
    mov rdx, qword ptr [rdi + rcx*8]
    test rdx, rdx
    jz .skip                        ; cold branch skips zero items
    add rax, rdx                    ; hot fall-through path
.skip:
    inc rcx
    jmp .loop
.done:
    ret
