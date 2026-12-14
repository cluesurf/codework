format ELF64
public bitwise_masks

MASK_A = 1100b
MASK_B = 1010b

section '.text' executable
; rdi = uint32_t out[4] receiving [AND, OR, XOR, 4-bit NOT]
bitwise_masks:
    mov eax, MASK_A
    and eax, MASK_B
    mov dword [rdi + 0], eax        ; 1000b (8)
    mov ecx, MASK_A
    or  ecx, MASK_B
    mov dword [rdi + 4], ecx        ; 1110b (14)
    mov edx, MASK_A
    xor edx, MASK_B
    mov dword [rdi + 8], edx        ; 0110b (6)
    mov esi, MASK_A
    not esi
    and esi, 1111b
    mov dword [rdi + 12], esi       ; 0011b (3)
    ret
