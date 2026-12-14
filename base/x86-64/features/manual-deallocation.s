extern malloc, free

section .text
    global sum_and_free

sum_and_free:
    push rbx
    push r12
    mov edi, 32                 ; 4 * sizeof(int64_t)
    call malloc
    mov rbx, rax                ; ptr
    mov qword [rbx + 0],  5
    mov qword [rbx + 8],  10
    mov qword [rbx + 16], 15
    mov qword [rbx + 24], 20
    mov r12, [rbx + 0]
    add r12, [rbx + 8]
    add r12, [rbx + 16]
    add r12, [rbx + 24]         ; sum = 50
    mov rdi, rbx
    call free
    xor rbx, rbx                ; ptr = NULL
    mov rax, r12
    pop r12
    pop rbx
    ret
