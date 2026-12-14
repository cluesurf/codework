; Bare-metal IA-32 object with zero libc or OS dependencies
bits 32
section .text
    global add_mmio
add_mmio:
    mov eax, [esp + 4]
    add eax, [esp + 8]
    ret
