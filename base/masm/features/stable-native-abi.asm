OPTION CASEMAP:NONE

Color STRUCT
    red   BYTE ?
    green BYTE ?
    blue  BYTE ?
Color ENDS

PUBLIC luminance

.code
; Stable Windows x64 ABI: rcx points to Color, returns average byte in al.
luminance PROC
    movzx eax, (Color PTR [rcx]).red
    movzx edx, (Color PTR [rcx]).green
    add eax, edx
    movzx edx, (Color PTR [rcx]).blue
    add eax, edx
    xor edx, edx
    mov r8d, 3
    div r8d                     ; luminance(128, 128, 128) -> 128
    ret
luminance ENDP
END
