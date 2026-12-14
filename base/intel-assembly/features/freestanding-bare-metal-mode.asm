; Freestanding bare-metal object: zero libc, zero OS runtime
section .text
    global add_mmio

add_mmio:
    mov eax, edi
    add eax, esi                    ; pure register addition
    ret
