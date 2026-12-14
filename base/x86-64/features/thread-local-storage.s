section .tbss align=8
    tls_counter resq 1

section .text
    global increment_tls_counter

; rdi = increment count (3 on thread A, 7 on thread B)
increment_tls_counter:
    mov rax, [fs:tls_counter wrt ..tpoff]
    add rax, rdi
    mov [fs:tls_counter wrt ..tpoff], rax
    ret
