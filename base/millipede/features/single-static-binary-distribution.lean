mp def helloExit : UInt64 := do
  let greeting : ByteArray := "Hello, Ada!\n".toUTF8
  return if greeting.size > 0 then 0 else 1

-- Emits one self-contained static executable with zero shared-library imports
-- Inspect with: file ./hello && ldd ./hello
