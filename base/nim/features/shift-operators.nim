let leftShifted = 3 shl 2
let arithRight = ashr(-16'i32, 2)
let logicalRight = cast[uint32](-16'i32) shr 2

echo leftShifted
echo arithRight
echo logicalRight
