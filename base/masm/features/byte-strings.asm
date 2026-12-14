OPTION CASEMAP:NONE

.const
magic     BYTE "PNG", 0Ah
magic_len EQU ($ - magic)

.code
; Returns length (4) in eax and octet magic[ecx] in edx.
inspectMagic PROC
    lea r8, magic
    movzx edx, byte ptr [r8 + rcx]
    mov eax, magic_len
    ret
inspectMagic ENDP
END
