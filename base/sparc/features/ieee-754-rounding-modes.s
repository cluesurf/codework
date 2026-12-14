! Switch %fsr RD field (bits 31:30): 2=+Inf (0x80000000), 3=-Inf (0xC0000000)
.global divide_with_rounding
divide_with_rounding:
    save %sp, -104, %sp
    sethi %hi(0x80000000), %l0
    st %l0, [%fp - 4]
    ld [%fp - 4], %fsr
    fdivd %f0, %f2, %f4
    sethi %hi(0xC0000000), %l0
    st %l0, [%fp - 4]
    ld [%fp - 4], %fsr
    fdivd %f0, %f2, %f6
    st %g0, [%fp - 4]
    ld [%fp - 4], %fsr
    fcmpd %f4, %f6
    ret
    restore
