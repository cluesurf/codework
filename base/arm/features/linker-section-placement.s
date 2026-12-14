.syntax unified
.section .boot_header,"a",%progbits
.balign 4
.global BOOT_MAGIC
BOOT_MAGIC:
    .word 0xCAFEBABE
