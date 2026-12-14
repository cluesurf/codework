; IA-32 Linux TLS via GS segment thread pointer
section .tbss
    tls_counter resd 1

section .text
increment_tls_three:
    mov ecx, 3
.loop:
    inc dword [gs:tls_counter@tpoff]
    loop .loop
    mov eax, [gs:tls_counter@tpoff]
    ret
