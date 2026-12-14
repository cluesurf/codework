# AltiVec/VMX unsigned 8-bit saturating add (250+|20=255) and sub (5-|12=0)
.globl saturating_u8_ops
saturating_u8_ops:
    vaddubs 2, 2, 3
    vsububs 4, 4, 5
    blr
