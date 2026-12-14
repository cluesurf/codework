@ ARM AAPCS (C ABI): int32 arguments in r0 and r1, int32 return in r0
.syntax unified
.global add_integers
.type add_integers, %function
add_integers:
    add r0, r0, r1
    bx lr
