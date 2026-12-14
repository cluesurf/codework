.rodata
greeting:
    .asciz "Hello, \"world\"\n"
    .equ greeting_len, . - greeting - 1
.text
.global check_greeting
// Returns greeting pointer in x0 and final byte (0x0A) in w1
check_greeting:
    adr x0, greeting
    ldrb w1, [x0, #(greeting_len - 1)]
    ret
