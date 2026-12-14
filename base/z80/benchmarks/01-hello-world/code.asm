    PUBLIC hello_message

    SECTION rodata_user
hello_bytes:
    DEFB "Hello, world!", 10

    SECTION code_user
hello_message:
    LD HL, hello_bytes
    LD BC, 14
    RET
