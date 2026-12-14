.text
.global inspect_bits
// inspect_bits(w0 = 0x000000F5) -> w0=popcount(6), w1=clz(24), w2=rol4(0xF50)
inspect_bits:
    fmov s0, w0
    cnt v0.8b, v0.8b
    addv b0, v0.8b
    umov w3, v0.b[0]
    clz w1, w0
    ror w2, w0, #28
    mov w0, w3
    ret
