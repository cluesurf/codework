.section .boot_header,"a",@progbits
.balign 4
.globl BOOT_MAGIC
BOOT_MAGIC:
    .long 0xCAFEBABE
