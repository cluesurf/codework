.set noreorder
.section .text
.globl checked_add_u8
# Returns sum in $v0 and ok flag in $v1 (1 = valid <= 255, 0 = overflow)
checked_add_u8:
    addu $v0, $a0, $a1     # (200, 50) -> 250; (250, 10) -> 260
    jr $ra
    sltiu $v1, $v0, 256    # 1 for 250, 0 for 260 (overflow detected)
