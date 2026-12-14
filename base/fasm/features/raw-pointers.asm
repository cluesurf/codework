format ELF64
public mutate_through_pointer

section '.text' executable
mutate_through_pointer:
    sub rsp, 8
    mov qword [rsp], 10             ; local count = 10
    lea rdx, [rsp]                  ; raw mutable pointer ptr = &count
    mov qword [rdx], 25             ; *ptr = 25
    mov rax, qword [rsp]            ; read back count -> 25
    add rsp, 8
    ret
