! SPARC uses % register-category sigils (%g global, %o out, %l local, %i in)
.section ".data"
scores:
    .word 10, 20
    .equ scores_len, (. - scores) / 4
meta_active:
    .word 1

.section ".text"
.global combine_sigil_values
combine_sigil_values:
    save %sp, -96, %sp
    mov 2, %l0
    mov scores_len, %l1
    add %l0, %l1, %i0
    ret
    restore
