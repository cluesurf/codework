    org 0x0100
    ld de, msg
    ld c, 9
    call 5
    ret
msg:
    defb 'Hello, World!', 13, 10, '$'
