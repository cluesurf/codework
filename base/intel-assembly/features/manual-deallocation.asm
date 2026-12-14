extern malloc, free

sum_and_free:
    push rbx
    push r12
    mov rdi, 16                     ; 4 * sizeof(int32_t)
    call malloc
    mov rbx, rax                    ; heap pointer
    mov dword ptr [rbx],      5
    mov dword ptr [rbx + 4],  10
    mov dword ptr [rbx + 8],  15
    mov dword ptr [rbx + 12], 20
    mov r12d, dword ptr [rbx]
    add r12d, dword ptr [rbx + 4]
    add r12d, dword ptr [rbx + 8]
    add r12d, dword ptr [rbx + 12]  ; sum = 50
    mov rdi, rbx
    call free
    xor rbx, rbx                    ; ptr = NULL
    mov eax, r12d
    pop r12
    pop rbx
    ret
