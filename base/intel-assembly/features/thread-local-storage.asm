; ELF x86-64 Local-Exec Thread-Local Storage via fs:
section .tbss
    align 8
    tls_counter resq 1

section .text
; rdi = increment count (3 for thread A, 7 for thread B)
increment_tls:
    add qword ptr fs:[tls_counter wrt ..tpoff], rdi
    mov rax, qword ptr fs:[tls_counter wrt ..tpoff]
    ret
