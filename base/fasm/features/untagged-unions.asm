format ELF64
public float_one_bits

section '.data' writeable align 4
float_bits:
    label .f    dword at $
    label .bits dword at $
    dd 1.0                          ; 1.0f overlays the same 4 bytes as .bits

section '.text' executable
float_one_bits:
    mov eax, dword [float_bits.bits] ; returns 0x3F800000
    ret
