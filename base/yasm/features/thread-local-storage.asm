BITS 64
section .tdata
tls_counter: dq 0

section .text
global inc_thread_counter
inc_thread_counter:
    mov rax, qword [fs:tls_counter wrt ..tpoff]
    add rax, rdi
    mov qword [fs:tls_counter wrt ..tpoff], rax
    ret
