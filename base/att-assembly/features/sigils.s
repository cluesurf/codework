.section .data
scores:
    .quad 10, 20
    .equ scores_len, (. - scores) / 8
meta_active:
    .quad 1

.section .text
.globl sigil_total
sigil_total:
    # AT&T sigils: $ prefixes immediates, % prefixes registers
    movq $2, %rax               # scalar immediate $2
    addq $scores_len, %rax      # add length of scores (2) -> 4
    ret
