format ELF64
public double_value

section '.text' executable
; Compute 2 * n for the signed 64-bit integer argument in rdi.
double_value:
    lea rax, [rdi + rdi]            ; double n using scaled address addition
    ret                             ; return 2 * n to caller
