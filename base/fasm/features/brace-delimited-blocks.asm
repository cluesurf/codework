format ELF64
public clamp_value

macro emit_clamp dst, low_reg, high_reg {
    cmp dst, low_reg
    cmovl dst, low_reg
    cmp dst, high_reg
    cmovg dst, high_reg
}

section '.text' executable
; rdi = value, rsi = low, rdx = high
clamp_value:
    mov rax, rdi
    emit_clamp rax, rsi, rdx
    ret
