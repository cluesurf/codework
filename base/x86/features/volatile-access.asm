; edi holds address of 32-bit hardware statusRegister
volatile_mmio:
    mov dword [edi], 0x1    ; emitted verbatim, never elided
    mov dword [edi], 0x2
    mov eax, [edi]          ; first volatile read
    mov edx, [edi]          ; second volatile read
    ret
