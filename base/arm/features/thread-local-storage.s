@ ARM EABI local-exec TLS via CP15 TPIDRURO thread pointer register
.syntax unified
.section .tbss,"awT",%nobits
.balign 4
tls_counter:
    .word 0
.text
.global bump_tls_counter
bump_tls_counter:
    mrc p15, 0, r1, c13, c0, 3   @ read hardware thread pointer
    ldr r2, .Loff
    ldr r3, [r1, r2]
    add r3, r3, r0
    str r3, [r1, r2]
    mov r0, r3
    bx lr
.Loff:
    .word tls_counter(tpoff)
