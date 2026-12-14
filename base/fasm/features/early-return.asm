format ELF64
public first_even

section '.text' executable
; rdi = int64 *nums, rsi = count -> first even element or -1
first_even:
    xor ecx, ecx
.scan:
    cmp rcx, rsi
    jge .not_found
    mov rax, qword [rdi + rcx * 8]
    test al, 1
    jz .found
    inc rcx
    jmp .scan
.found:
    ret
.not_found:
    mov rax, -1
    ret
