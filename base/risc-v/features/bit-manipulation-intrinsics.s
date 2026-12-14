.section .text
.globl inspect_bits
inspect_bits:
    cpopw a1, a0                # Zbb popcount(0xF5) -> 6
    clzw a2, a0                 # Zbb leadingZeros(0xF5) -> 24
    li t0, 4
    rolw a3, a0, t0             # Zbb rotateLeft(0xF5, 4) -> 0x00000F50
    ret
