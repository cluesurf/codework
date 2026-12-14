format ELF64
public cache_line_alignment

CACHE_LINE_ALIGN = 64

section '.data' writeable align 64
align CACHE_LINE_ALIGN
cache_line_counter:
    .count dq 0

section '.text' executable
cache_line_alignment:
    mov eax, CACHE_LINE_ALIGN       ; alignment = 64
    lea rdx, [cache_line_counter]
    and rdx, CACHE_LINE_ALIGN - 1   ; address mod 64 = 0
    ret
