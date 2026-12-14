; Deterministic AVR object with zero embedded paths or timestamps:
; avr-as -mmcu=atmega328p --no-debug-prefix-map hello.s -o hello.o
.section .rodata
.global hello_msg
hello_msg:
    .asciz "Hello, Ada!\n"

.text
.global get_hello
get_hello:
    ldi r24, lo8(hello_msg)
    ldi r25, hi8(hello_msg)
    ret
