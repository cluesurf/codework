section .text
    global first_even

; rdi = int64_t *nums, rsi = size_t len
first_even:
    xor rcx, rcx
.loop:
    cmp rcx, rsi
    jae .not_found
    mov rax, [rdi + rcx*8]
    test al, 1
    jz .done                ; return immediately on first even element
    inc rcx
    jmp .loop
.not_found:
    mov rax, -1
.done:
    ret
