.section "socket","ax",@progbits
.globl hello_message
.type hello_message, @function
hello_message:
    r2 = 0x48
    *(u8 *)(r1 + 0) = r2
    r2 = 0x65
    *(u8 *)(r1 + 1) = r2
    r2 = 0x6c
    *(u8 *)(r1 + 2) = r2
    *(u8 *)(r1 + 3) = r2
    r2 = 0x6f
    *(u8 *)(r1 + 4) = r2
    r2 = 0x2c
    *(u8 *)(r1 + 5) = r2
    r2 = 0x20
    *(u8 *)(r1 + 6) = r2
    r2 = 0x77
    *(u8 *)(r1 + 7) = r2
    r2 = 0x6f
    *(u8 *)(r1 + 8) = r2
    r2 = 0x72
    *(u8 *)(r1 + 9) = r2
    r2 = 0x6c
    *(u8 *)(r1 + 10) = r2
    r2 = 0x64
    *(u8 *)(r1 + 11) = r2
    r2 = 0x21
    *(u8 *)(r1 + 12) = r2
    r2 = 0x0a
    *(u8 *)(r1 + 13) = r2
    r0 = 14
    exit
.size hello_message, .-hello_message
