.text
.global process
// process(w0 = ok1, w1 = ok2) -> 1 if both succeed, 0 otherwise
process:
    mov w2, #0
    cbz w0, .Lcleanup
    cbz w1, .Lcleanup
    mov w2, #1
    b .Lcleanup
.Lcleanup:
    mov w0, w2
    ret
