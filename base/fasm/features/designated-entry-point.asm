format ELF64 executable 3
entry main

segment readable executable
main:
    mov eax, 1                      ; sys_write
    mov edi, 1                      ; stdout
    lea rsi, [msg]
    mov edx, msg_len
    syscall

    mov eax, 60                     ; sys_exit
    xor edi, edi                    ; exit code 0
    syscall

segment readable
msg     db 'ready', 10
msg_len = $ - msg
