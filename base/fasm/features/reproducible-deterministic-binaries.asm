; FASM omits build paths and timestamps by default, yielding identical SHA-256 outputs
format ELF64 executable 3
entry start

segment readable executable
start:
    mov eax, 1                      ; sys_write
    mov edi, 1
    lea rsi, [banner]
    mov edx, banner_len
    syscall
    mov eax, 60                     ; sys_exit(0)
    xor edi, edi
    syscall

segment readable
banner     db 'Hello, Ada!', 10
banner_len = $ - banner
