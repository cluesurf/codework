format ELF64
public increment_tls_counter

TLS_COUNTER_OFFSET = -8

section '.text' executable
; rdi = iterations (3 on thread A, 7 on thread B); fs: isolates each OS thread
increment_tls_counter:
    mov rcx, rdi
    test rcx, rcx
    jle .done
.step:
    inc qword [fs:TLS_COUNTER_OFFSET]
    dec rcx
    jnz .step
.done:
    mov rax, qword [fs:TLS_COUNTER_OFFSET]
    ret
