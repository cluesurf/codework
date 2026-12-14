.const
hello_bytes BYTE "Hello, world!", 10
hello_length EQU ($ - hello_bytes)

.code
hello_message PROC
    lea rax, hello_bytes
    mov edx, hello_length
    ret
hello_message ENDP
