// Jsonnet shifts operate on 64-bit signed integers; masking with 2^32 - 1
// performs a 32-bit logical unsigned right shift.
local unsignedRightShift32(value, bits) =
  (value & 4294967295) >> bits;

{
  leftShift: 3 << 2,                         // 12
  arithmeticRightShift: -16 >> 2,            // -4
  logicalRightShift32: unsignedRightShift32(-16, 2),   // 1073741820
}
