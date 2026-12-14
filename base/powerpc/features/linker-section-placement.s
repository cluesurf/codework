# Place BOOT_MAGIC explicitly in the .boot_header linker section
.section .boot_header, "a"
.p2align 2
.globl boot_magic
boot_magic:
    .long 0xCAFEBABE
