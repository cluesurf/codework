.data
.balign 64
.global cache_line_counter
cache_line_counter:
    .xword 0
.text
.global check_alignment
// Returns 64 in x0 and (address mod 64) = 0 in x1
check_alignment:
    adrp x2, cache_line_counter
    add x2, x2, :lo12:cache_line_counter
    mov x0, #64
    and x1, x2, #63
    ret
