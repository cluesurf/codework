! Stable SPARC C-ABI luminance(const Color *%o0) -> (77*r + 150*g + 29*b) >> 8
.global luminance
.type luminance, #function
luminance:
    ldub [%o0 + 0], %o1
    ldub [%o0 + 1], %o2
    ldub [%o0 + 2], %o3
    smul %o1, 77, %o1
    smul %o2, 150, %o2
    smul %o3, 29, %o3
    add %o1, %o2, %o0
    add %o0, %o3, %o0
    retl
    srl %o0, 8, %o0
