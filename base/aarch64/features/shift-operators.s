.text
.global shift_demo
// Returns 3<<2 = 12 (w0), -16>>2 arith = -4 (w1), -16>>>2 logic = 1073741820 (w2)
shift_demo:
    mov w0, #3
    lsl w0, w0, #2
    mov w1, #-16
    asr w1, w1, #2
    mov w2, #-16
    lsr w2, w2, #2
    ret
