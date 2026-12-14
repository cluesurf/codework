.syntax unified
.data
.balign 64
.global cache_line_counter
cache_line_counter:
    .quad 0
.text
.global counter_align_rem
counter_align_rem:
    ldr r0, =cache_line_counter
    and r0, r0, #63     @ address mod 64 == 0
    bx lr
