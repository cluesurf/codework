section .text
global write_through_pointer
write_through_pointer:
    sub rsp, 8
    mov qword [rsp], 10
    lea rdi, [rsp]
    mov qword [rdi], 25
    mov rax, [rsp]
    add rsp, 8
    ret
