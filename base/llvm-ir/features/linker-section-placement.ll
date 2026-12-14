; Place BOOT_MAGIC (0xCAFEBABE) in a custom .boot_header linker section
@BOOT_MAGIC = constant i32 3405691582, section ".boot_header", align 4

define i32 @readBootMagic() {
entry:
  %magic = load i32, ptr @BOOT_MAGIC, align 4
  ret i32 %magic
}
