OPTION CASEMAP:NONE

.const
add_lhs BYTE 250, 15 DUP (0)
add_rhs BYTE  20, 15 DUP (0)
sub_lhs BYTE   5, 15 DUP (0)
sub_rhs BYTE  12, 15 DUP (0)

.code
; Unsigned 8-bit saturating add (255 in eax) and sub (0 in edx).
demoSaturating PROC
    movdqu xmm0, xmmword ptr [add_lhs]
    paddusb xmm0, xmmword ptr [add_rhs]
    movd eax, xmm0
    and eax, 0FFh               ; 255
    movdqu xmm1, xmmword ptr [sub_lhs]
    psubusb xmm1, xmmword ptr [sub_rhs]
    movd edx, xmm1
    and edx, 0FFh               ; 0
    ret
demoSaturating ENDP
END
