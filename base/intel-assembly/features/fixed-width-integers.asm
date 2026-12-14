section .data
    small   db 127                  ; exact 1-byte Int8
    port    dw 65535                ; exact 2-byte UInt16
    counter dq 1000000000000        ; exact 8-byte Int64

section .text
load_fixed_widths:
    movsx eax, byte ptr [rel small] ; sign-extend 8-bit => 127
    movzx ecx, word ptr [rel port]  ; zero-extend 16-bit => 65535
    mov   rdx, qword ptr [rel counter]
    ret
