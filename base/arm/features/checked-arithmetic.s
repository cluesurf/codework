@ Checked u8 add: returns sum in r0 and overflow flag (0=ok, 1=overflow) in r1
.syntax unified
.global checked_add_u8
checked_add_u8:
    add r2, r0, r1
    cmp r2, #255
    movls r0, r2
    movls r1, #0        @ ok (e.g. 200 + 50 = 250)
    movhi r0, #0
    movhi r1, #1        @ overflow (e.g. 250 + 10 > 255)
    bx lr
