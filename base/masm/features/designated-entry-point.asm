OPTION CASEMAP:NONE

EXTERN GetStdHandle:PROC
EXTERN WriteFile:PROC
EXTERN ExitProcess:PROC

.const
ready_msg BYTE "ready", 0Ah
ready_len EQU ($ - ready_msg)

.code
main PROC
    sub rsp, 56
    mov ecx, -11                ; STD_OUTPUT_HANDLE
    call GetStdHandle
    mov rcx, rax
    lea rdx, ready_msg
    mov r8d, ready_len
    lea r9, [rsp + 40]
    mov qword ptr [rsp + 32], 0
    call WriteFile
    xor ecx, ecx                ; exit code 0
    call ExitProcess
main ENDP
END
