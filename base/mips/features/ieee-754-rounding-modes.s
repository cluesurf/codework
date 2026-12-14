.set noreorder
.section .rodata
one_val:   .double 1.0
three_val: .double 3.0

.section .text
.globl compare_rounding
compare_rounding:
    la $t0, one_val
    ldc1 $f4, 0($t0)
    ldc1 $f6, 8($t0)
    cfc1 $t1, $31          # save FCSR
    andi $t2, $t1, 0xFFFC
    ori $t3, $t2, 2        # RM = 2 (+infinity)
    ctc1 $t3, $31
    div.d $f0, $f4, $f6    # upwardResult
    ori $t3, $t2, 3        # RM = 3 (-infinity)
    ctc1 $t3, $31
    div.d $f2, $f4, $f6    # downwardResult
    ctc1 $t1, $31          # restore FCSR
    c.lt.d $f2, $f0        # true: upwardResult > downwardResult
    jr $ra
    nop
