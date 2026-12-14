OPTION CASEMAP:NONE

.code
; MASM preserves every MMIO store and load verbatim with zero coalescing.
; rcx = volatile statusRegister pointer (32-bit word)
pulseStatusRegister PROC
    mov dword ptr [rcx], 1      ; first volatile store (0x1)
    mov dword ptr [rcx], 2      ; second volatile store (0x2)
    mov eax, dword ptr [rcx]    ; first volatile read
    mov edx, dword ptr [rcx]    ; second volatile read
    ret
pulseStatusRegister ENDP
END
