format ELF64
public isolated_memories

section '.code_data' writeable
code_data    rb 64

section '.scratch_data' writeable
scratch_data rb 64

section '.text' executable
isolated_memories:
    lea rdi, [code_data]            ; linear memory 0 base
    lea rsi, [scratch_data]         ; linear memory 1 base
    mov byte [rdi + 0], 0x11
    mov byte [rsi + 0], 0x22
    movzx eax, byte [rdi + 0]       ; 0x11 from memory 0
    movzx edx, byte [rsi + 0]       ; 0x22 from memory 1
    ret
