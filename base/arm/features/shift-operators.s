@ r0 = 3 << 2 (12), r1 = -16 >> 2 arith (-4), r2 = -16 >>> 2 logical (1073741820)
.syntax unified
.global shift_demo
shift_demo:
    mov r0, #3
    lsl r0, r0, #2      @ 12
    mvn r3, #15         @ -16 (0xFFFFFFF0)
    asr r1, r3, #2      @ -4
    lsr r2, r3, #2      @ 1073741820 (0x3FFFFFFC)
    bx lr
