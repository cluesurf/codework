OPTION CASEMAP:NONE

EXTERN abs:PROC

.code
; Calls C runtime abs(-42) -> 42 and abs(17) -> 17 across the C ABI.
demoExternAbs PROC
    push rbx
    sub rsp, 32                 ; 32-byte shadow space, 16-byte aligned
    mov ecx, -42
    call abs                    ; eax = 42
    mov ebx, eax                ; preserve across second call
    mov ecx, 17
    call abs                    ; eax = 17
    mov edx, eax
    mov eax, ebx                ; eax = 42, edx = 17
    add rsp, 32
    pop rbx
    ret
demoExternAbs ENDP
END
