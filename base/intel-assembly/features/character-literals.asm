; Single-character literal and Unicode scalar code points
section .rodata
    letter dd 'A'           ; ASCII scalar value 65 (0x41)
    omega  dd 0x03A9        ; Unicode scalar value for 'Ω' (937)

section .text
get_char_codes:
    mov eax, dword ptr [rel letter] ; eax = 65 ('A')
    mov edx, dword ptr [rel omega]  ; edx = 937 ('Ω')
    ret
