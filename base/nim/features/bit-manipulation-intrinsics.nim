import std/[bitops, strutils]

proc inspectBits(value: uint32): tuple[popcount, leadingZeros: int, rotated: uint32] =
  (
    popcount: countSetBits(value),
    leadingZeros: countLeadingZeroBits(value),
    rotated: rotateLeftBits(value, 4),
  )

let info = inspectBits(0x000000F5'u32)
echo info.popcount, " ", info.leadingZeros, " 0x", toHex(info.rotated, 8)
