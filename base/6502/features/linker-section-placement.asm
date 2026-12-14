; Place BOOT_MAGIC explicitly in custom linker section BOOT_HEADER
        .segment "BOOT_HEADER"
        .export boot_magic
boot_magic:
        .dword $CAFEBABE
