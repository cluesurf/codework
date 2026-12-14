.section .rodata
letter:
    .long 'A'            # Unicode U+0041 (65)
omega:
    .long 0x03A9         # Unicode U+03A9 (937) for 'Ω'
.section .text
.globl readCodePoints
readCodePoints:
    larl %r1, letter
    llgf %r2, 0(%r1)     # %r2 = 65
    larl %r1, omega
    llgf %r3, 0(%r1)     # %r3 = 937
    br %r14
