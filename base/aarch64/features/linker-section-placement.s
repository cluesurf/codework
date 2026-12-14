.section .boot_header, "a", @progbits
.balign 4
.global boot_magic
boot_magic:
    .word 0xCAFEBABE
.text
.global read_boot_magic
read_boot_magic:
    adrp x0, boot_magic
    ldr w0, [x0, :lo12:boot_magic]
    ret
