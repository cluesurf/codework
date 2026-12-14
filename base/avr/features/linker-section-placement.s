; Place 32-bit BOOT_MAGIC inside explicit .boot_header output section
.section .boot_header, "a", @progbits
.global BOOT_MAGIC
BOOT_MAGIC:
    .long 0xCAFEBABE
