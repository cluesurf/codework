.macro greet_msg label, name, punctuation=!
\label:
    .asciz "Hello, \name\punctuation"
.endm

.section .rodata
greet_msg msg_default, Ada
greet_msg msg_custom, Ada, ?
