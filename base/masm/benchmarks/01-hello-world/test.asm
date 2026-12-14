OPTION CASEMAP:NONE

EXTERN GetStdHandle:PROC
EXTERN WriteFile:PROC
EXTERN ExitProcess:PROC

INCLUDE code.asm

.code
main PROC
    sub rsp, 56

    call hello_message
    mov rbx, rax
    mov esi, edx

    mov ecx, -11
    call GetStdHandle

    mov rcx, rax
    mov rdx, rbx
    mov r8d, esi
    lea r9, [rsp + 40]
    mov qword ptr [rsp + 32], 0
    call WriteFile

    xor ecx, ecx
    call ExitProcess
main ENDP
END
