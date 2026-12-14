! Place BOOT_MAGIC explicitly in the .boot_header output section
.section ".boot_header", "a"
.align 4
.global boot_magic
boot_magic:
    .word 0xCAFEBABE
