.text
.global sum_non_zero
// sum_non_zero(x0 = int32_t *items, x1 = len) -> x0 = sum
sum_non_zero:
    mov x2, #0
    cbz x1, .Ldone
.Lloop:
    prfm pldl1keep, [x0, #32]
    ldr w3, [x0], #4
    cbz w3, .Lskip
    add x2, x2, w3, sxtw
.Lskip:
    subs x1, x1, #1
    b.ne .Lloop
.Ldone:
    mov x0, x2
    ret
