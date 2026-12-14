mp def helloLen : UInt64 := do
  let bytes : ByteArray := "Hello, Ada!\n".toUTF8
  return bytes.size.toUInt64

-- Millipede emits native ELF (x86_64-linux) and Mach-O (aarch64-macos)
-- directly from Lean functions without installing external cross sysroots
def targets : List String := ["x86_64-linux", "aarch64-macos"]
