section .text
    global addRegisters

; SysV AMD64 ABI: rax = rdi + rsi
addRegisters:
    mov rax, rdi
    add rax, rsi
    ret
