.section .bss
.balign 2
network_header:
    .space 2

.section .text
.globl store_big_endian_port
store_big_endian_port:
    la t0, network_header
    li t1, 0x1F90               # port 8080
    srli t2, t1, 8
    sb t2, 0(t0)                # byte0 = 0x1F
    sb t1, 1(t0)                # byte1 = 0x90
    lbu a0, 0(t0)
    lbu a1, 1(t0)
    ret
