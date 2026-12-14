#Requires AutoHotkey v2.0

; AutoHotkey v2 supports hexadecimal literals natively with 0x.
ParseRadix(digits, base) {
    total := 0
    loop parse digits {
        total := total * base + Integer(A_LoopField)
    }
    return total
}

fromBinary := ParseRadix("101010", 2)
fromOctal := ParseRadix("52", 8)
fromHex := 0x2A
allEqual := (fromBinary = 42) && (fromOctal = 42) && (fromHex = 42)
