BITS 64
section .text
global write_via_ptr
write_via_ptr:
    sub rsp, 8
    mov qword [rsp], 10
    lea rdi, [rsp]
    mov qword [rdi], 25
    mov rax, [rsp]
    add rsp, 8
    ret
