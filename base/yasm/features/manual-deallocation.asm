BITS 64
extern malloc
extern free
section .text
global sum_heap_four
sum_heap_four:
    push rbx
    push r12
    sub rsp, 8
    mov rdi, 32
    call malloc
    mov rbx, rax
    mov qword [rbx], 5
    mov qword [rbx + 8], 10
    mov qword [rbx + 16], 15
    mov qword [rbx + 24], 20
    mov r12, [rbx]
    add r12, [rbx + 8]
    add r12, [rbx + 16]
    add r12, [rbx + 24]
    mov rdi, rbx
    call free
    xor rbx, rbx
    mov rax, r12
    add rsp, 8
    pop r12
    pop rbx
    ret
