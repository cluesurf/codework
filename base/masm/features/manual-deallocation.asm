OPTION CASEMAP:NONE

EXTERN GetProcessHeap:PROC
EXTERN HeapAlloc:PROC
EXTERN HeapFree:PROC

.code
sumAndFreeHeapArray PROC
    push rbx
    push rsi
    push rdi
    sub rsp, 32                 ; 32-byte shadow space, 16-byte aligned
    call GetProcessHeap
    mov rsi, rax
    mov rcx, rsi
    xor edx, edx
    mov r8d, 16                 ; 4 DWORDs
    call HeapAlloc
    mov rbx, rax
    mov dword ptr [rbx + 0], 5
    mov dword ptr [rbx + 4], 10
    mov dword ptr [rbx + 8], 15
    mov dword ptr [rbx + 12], 20
    mov edi, [rbx + 0]
    add edi, [rbx + 4]
    add edi, [rbx + 8]
    add edi, [rbx + 12]
    mov rcx, rsi
    xor edx, edx
    mov r8, rbx
    call HeapFree
    xor rbx, rbx                ; clear freed pointer to null
    mov eax, edi                ; returns 50
    add rsp, 32
    pop rdi
    pop rsi
    pop rbx
    ret
sumAndFreeHeapArray ENDP
END
