format ELF64
public verify_radices

BIN_42 = 101010b
OCT_42 = 52o
HEX_42 = 0x2A

assert BIN_42 = OCT_42
assert OCT_42 = HEX_42

section '.text' executable
verify_radices:
    mov eax, BIN_42
    cmp eax, OCT_42
    jne .mismatch
    cmp eax, HEX_42
    jne .mismatch
    ret                             ; returns 42 when all radices match
.mismatch:
    xor eax, eax
    ret
