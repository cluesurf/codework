format ELF64
public add_integers
public call_via_c_abi

section '.text' executable
; System V AMD64 C ABI: edi = left, esi = right -> eax = sum
add_integers:
    lea eax, [rdi + rsi]
    ret

call_via_c_abi:
    lea rax, [add_integers]
    mov edi, 19
    mov esi, 23
    call rax                        ; returns 42
    ret
