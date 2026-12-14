extern malloc
extern free

section .text
global sum_heap_array
sum_heap_array:
    push rbx
    mov rdi, 32
    call malloc
    mov rbx, rax
    mov qword [rbx], 5
    mov qword [rbx + 8], 10
    mov qword [rbx + 16], 15
    mov qword [rbx + 24], 20
    mov rax, [rbx]
    add rax, [rbx + 8]
    add rax, [rbx + 16]
    add rax, [rbx + 24]
    push rax
    mov rdi, rbx
    call free
    xor rbx, rbx
    pop rax
    pop rbx
    ret
