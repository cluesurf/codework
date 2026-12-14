section .data
    align 64
cache_line_counter:
    dq 0                        ; 64-bit count aligned to 64 bytes

section .text
    global counter_align_offset

; Returns (&cache_line_counter) % 64 (guaranteed 0)
counter_align_offset:
    lea rax, [rel cache_line_counter]
    and rax, 63
    ret
