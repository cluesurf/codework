format ELF64 executable 3
entry start

segment readable executable
start:
    mov eax, 1                      ; sys_write
    mov edi, 1                      ; stdout
    lea rsi, [message]
    mov edx, message_len
    syscall

    mov eax, 60                     ; sys_exit
    xor edi, edi
    syscall

segment readable
message     db 'Hello, Ada!', 10
message_len = $ - message
