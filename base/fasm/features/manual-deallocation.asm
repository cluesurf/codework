format ELF64
extrn malloc
extrn free
public sum_and_free

section '.text' executable
sum_and_free:
    push rbx
    push r12
    push rbp
    mov edi, 32                     ; 4 * 8-byte integers
    call malloc
    mov rbx, rax
    mov qword [rbx + 0], 5
    mov qword [rbx + 8], 10
    mov qword [rbx + 16], 15
    mov qword [rbx + 24], 20
    mov r12, qword [rbx + 0]
    add r12, qword [rbx + 8]
    add r12, qword [rbx + 16]
    add r12, qword [rbx + 24]       ; sum = 50
    mov rdi, rbx
    call free
    xor rbx, rbx                    ; clear freed pointer to null
    mov rax, r12
    pop rbp
    pop r12
    pop rbx
    ret
