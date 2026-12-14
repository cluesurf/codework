; Place BOOT_MAGIC inside explicit .boot_header linker section
section .boot_header alloc noexec nowrite
    global BOOT_MAGIC
    align 4
BOOT_MAGIC:
    dd 0xCAFEBABE
