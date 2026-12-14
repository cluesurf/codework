section .text
    global write_via_raw_ptr

write_via_raw_ptr:
    sub rsp, 16
    mov qword [rsp], 10     ; local count = 10
    lea rdi, [rsp]          ; ptr = &count
    mov qword [rdi], 25     ; *ptr = 25
    mov rax, [rsp]          ; read back count -> 25
    add rsp, 16
    ret
