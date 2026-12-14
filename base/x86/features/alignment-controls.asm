section .bss
    align 64
cache_line_counter:
    resq 1

section .text
check_alignment:
    lea eax, [cache_line_counter]
    and eax, 63             ; address mod 64 == 0
    ret
