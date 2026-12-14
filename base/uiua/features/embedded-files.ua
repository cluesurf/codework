# Comptime evaluates &fras at compile time, baking version.txt directly into the bytecode.
VersionRaw ← comptime(&fras "version.txt")

DropLeading ← |1.1 ↘ /+ \× ∊ ∶ " \t\r\n" .
Trim ← |1.1 ⍜⇌DropLeading DropLeading

Version ← Trim VersionRaw
ByteLen ← ⧻ Version
⍤ "expected 1.4.0" ≍ "1.4.0" Version
⍤ "expected 5 bytes" =5 ByteLen
&p {Version ByteLen}
