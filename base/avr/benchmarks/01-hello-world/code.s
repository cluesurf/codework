.section .progmem.data,"a",@progbits
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    movw r26, r24
    ldi r30, lo8(hello_bytes)
    ldi r31, hi8(hello_bytes)
    ldi r19, 14
.Lcopy_loop:
    lpm r18, Z+
    st X+, r18
    dec r19
    brne .Lcopy_loop

    ldi r24, 14
    ldi r25, 0
    ret
.size hello_message, .-hello_message
