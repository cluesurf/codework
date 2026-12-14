; Explicitly address System V x86-64 argument and return registers
addRegisters:
    mov rax, rdi
    add rax, rsi                    ; rax = rdi + rsi
    ret
