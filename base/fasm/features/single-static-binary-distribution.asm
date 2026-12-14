; Emits a standalone static ELF64 executable with zero PT_INTERP and zero shared libraries
format ELF64 executable 3
entry start

segment readable executable
start:
    mov eax, 1                      ; Linux sys_write
    mov edi, 1                      ; stdout
    lea rsi, [hello_msg]
    mov edx, hello_len
    syscall

    mov eax, 60                     ; Linux sys_exit
    xor edi, edi
    syscall

segment readable
hello_msg db 'Hello, Ada!', 10
hello_len = $ - hello_msg
