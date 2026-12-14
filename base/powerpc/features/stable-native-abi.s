# Stable C-ABI luminance(const Color *r3) -> (77*r + 150*g + 29*b) >> 8
.globl luminance
.type luminance, @function
luminance:
    lbz 4, 0(3)
    lbz 5, 1(3)
    lbz 6, 2(3)
    mulli 4, 4, 77
    mulli 5, 5, 150
    mulli 6, 6, 29
    add 3, 4, 5
    add 3, 3, 6
    srwi 3, 3, 8
    blr
