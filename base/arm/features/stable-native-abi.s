@ AAPCS stable ABI: Color { uint8_t r, g, b } passed as 3-byte struct in r0, returns uint8_t in r0
.syntax unified
.global luminance
.type luminance, %function
luminance:
    and r1, r0, #0xFF          @ red
    ubfx r2, r0, #8, #8        @ green
    ubfx r3, r0, #16, #8       @ blue
    add r0, r1, r2
    add r0, r0, r3
    movw r1, #0x5556           @ divide by 3 via reciprocal multiply
    mul r0, r0, r1
    lsr r0, r0, #16
    bx lr
