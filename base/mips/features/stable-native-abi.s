.set noreorder
.section .text
.globl luminance
.type luminance, @function
# MIPS O32 C ABI passes Color { u8 red, u8 green, u8 blue } packed in $a0
luminance:
    andi $t0, $a0, 0xFF    # red
    srl $t1, $a0, 8
    andi $t1, $t1, 0xFF    # green
    srl $t2, $a0, 16
    andi $t2, $t2, 0xFF    # blue
    addu $t0, $t0, $t1
    addu $t0, $t0, $t2
    li $t3, 3
    divu $t0, $t3
    jr $ra
    mflo $v0               # (128 + 128 + 128) / 3 == 128
