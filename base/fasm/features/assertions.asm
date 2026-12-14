format ELF64
public positive_ratio

DEFAULT_DENOM = 4
assert DEFAULT_DENOM > 0

section '.text' executable
; edi = numerator, esi = denominator
positive_ratio:
    test esi, esi
    jle .assert_fail
    mov eax, edi
    cdq
    idiv esi
    ret
.assert_fail:
    ud2                             ; trap immediately when denominator <= 0
