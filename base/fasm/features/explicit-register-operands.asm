format ELF64
public add_registers

section '.text' executable
; Adds argument registers rdi and rsi directly into return register rax
add_registers:
    mov rax, rdi
    add rax, rsi
    ret
