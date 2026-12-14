.data
score:
    .xword 10
.text
.global update_score
update_score:
    adrp x1, score
    add x1, x1, :lo12:score
    ldr x0, [x1]
    add x0, x0, #15
    str x0, [x1]
    mov x0, #40
    str x0, [x1]
    ldr x0, [x1]
    ret
