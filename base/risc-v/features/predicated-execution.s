.section .text
.globl clamp_positive
clamp_positive:
    slt t0, zero, a0            # t0 = (a0 > 0) ? 1 : 0
    czero.eqz a0, a0, t0        # Zicond branchless select: 0 if t0 == 0
    ret
