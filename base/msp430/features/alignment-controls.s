; 64-byte aligned 64-bit counter in .data
.section .data
.balign 64
.global cache_line_counter
cache_line_counter:
    .quad 0

.section .text
.global check_alignment
check_alignment:
    mov.w #cache_line_counter, r12
    and.w #63, r12             ; address mod 64 == 0
    mov.w #64, r13             ; declared alignment = 64
    ret
