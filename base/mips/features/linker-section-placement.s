.set noreorder
.section .boot_header, "a", @progbits
.balign 4
.globl BOOT_MAGIC
BOOT_MAGIC:
    .word 0xCAFEBABE

.section .text
.globl read_boot_magic
read_boot_magic:
    la $t0, BOOT_MAGIC
    lw $v0, 0($t0)
    jr $ra
    nop
