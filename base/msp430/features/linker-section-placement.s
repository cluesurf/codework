; Place 32-bit boot magic into explicit .boot_header linker section
.section .boot_header, "a", @progbits
.balign 4
.global BOOT_MAGIC
BOOT_MAGIC:
    .long 0xCAFEBABE
