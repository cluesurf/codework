hello_message:
    mov rax, hello_bytes
    mov edx, hello_length
    ret

hello_bytes db 'Hello, world!', 10
hello_length = $ - hello_bytes
