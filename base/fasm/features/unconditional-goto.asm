format ELF64
public process_steps

section '.data' writeable
cleanup_runs dq 0

section '.text' executable
; rdi = ok1, rsi = ok2 -> jumps directly to shared .cleanup on any failure
process_steps:
    mov eax, -1
    test rdi, rdi
    jz .cleanup
    mov eax, -2
    test rsi, rsi
    jz .cleanup
    xor eax, eax
    jmp .cleanup
.cleanup:
    inc qword [cleanup_runs]
    ret
