; rdi = int64_t *nums, rsi = count
first_even:
    xor rcx, rcx
.loop:
    cmp rcx, rsi
    jge .not_found
    mov rax, qword ptr [rdi + rcx*8]
    test rax, 1
    jz .found               ; early return on first even integer
    inc rcx
    jmp .loop
.found:
    ret
.not_found:
    mov rax, -1
    ret
