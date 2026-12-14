section .tbss
tls_counter: resq 1

section .text
global add_thread_local
add_thread_local:
    add qword [fs:tls_counter wrt ..tpoff], rdi
    mov rax, [fs:tls_counter wrt ..tpoff]
    ret
