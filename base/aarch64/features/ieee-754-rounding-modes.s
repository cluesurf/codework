.rodata
.balign 8
c_one:   .double 1.0
c_three: .double 3.0
.text
.global rounded_thirds
// Computes 1.0/3.0 upward (d0) and downward (d1), returns (d0 > d1) in w0
rounded_thirds:
    adr x0, c_one
    ldr d2, [x0]
    ldr d3, [x0, #8]
    mrs x1, fpcr
    bic x2, x1, #(3 << 22)
    orr x3, x2, #(1 << 22)
    msr fpcr, x3
    fdiv d0, d2, d3
    orr x3, x2, #(2 << 22)
    msr fpcr, x3
    fdiv d1, d2, d3
    msr fpcr, x1
    fcmp d0, d1
    cset w0, gt
    ret
