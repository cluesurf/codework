section .boot_header alloc noexec nowrite align=4
global BOOT_MAGIC
BOOT_MAGIC:
    dd 0xCAFEBABE
