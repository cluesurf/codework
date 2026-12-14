mp def writeGreeting : UInt64 := do
  let msg : ByteArray := "Hello, Ada!\n".toUTF8
  -- Compiled straight from Lean 4 to native machine bytes with no interpreter
  return msg.size.toUInt64

def main : IO Unit :=
  IO.println "Hello, Ada!"
