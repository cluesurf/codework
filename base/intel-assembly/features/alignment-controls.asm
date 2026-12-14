; Force 64-byte cache-line alignment on CacheLineCounter
section .data
    align 64
CacheLineCounter:
    dq 0                            ; 64-bit count on 64-byte boundary

section .text
check_alignment:
    lea rax, [rel CacheLineCounter]
    and rax, 63                     ; address mod 64 == 0
    ret
