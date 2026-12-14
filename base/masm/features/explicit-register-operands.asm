OPTION CASEMAP:NONE

.code
; Windows x64 ABI: adds first two register arguments (rcx + rdx) into rax.
addRegisters PROC
    mov rax, rcx
    add rax, rdx
    ret                         ; addRegisters(17, 25) -> 42
addRegisters ENDP
END
