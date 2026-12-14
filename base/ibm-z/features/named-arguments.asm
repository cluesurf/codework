.macro CONNECT host, port, tls
.if \tls
    .asciz "https://\host:\port"
.else
    .asciz "http://\host:\port"
.endif
.endm
.section .rodata
endpoint:
    CONNECT tls=1, port=443, host=example.com
.section .text
.globl getEndpoint
getEndpoint:
    larl %r2, endpoint
    br %r14
