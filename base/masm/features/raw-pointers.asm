OPTION CASEMAP:NONE

.code
; Takes raw stack address of local count = 10, stores 25 through pointer.
mutateThroughRawPointer PROC
    sub rsp, 16
    mov dword ptr [rsp], 10     ; local count = 10
    lea rcx, [rsp]              ; raw pointer ptr = &count
    mov dword ptr [rcx], 25     ; *ptr = 25
    mov eax, dword ptr [rsp]    ; read back count == 25
    add rsp, 16
    ret
mutateThroughRawPointer ENDP
END
