.text
.global first_even
// first_even(x0 = nums_ptr, x1 = count) -> first even int or -1
first_even:
    cbz x1, .Lnot_found
.Lloop:
    ldr x2, [x0], #8
    tbz x2, #0, .Lfound
    subs x1, x1, #1
    b.ne .Lloop
.Lnot_found:
    mov x0, #-1
    ret
.Lfound:
    mov x0, x2
    ret
