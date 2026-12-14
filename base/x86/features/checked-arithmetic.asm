; checked_add_u8(al = a, dl = b) -> al = sum, ecx = 0 (ok) or 1 (overflow)
checked_add_u8:
    xor ecx, ecx
    add al, dl
    jc .overflow
    ret
.overflow:
    mov ecx, 1
    ret
