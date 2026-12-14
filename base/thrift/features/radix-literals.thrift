// Decimal and hexadecimal integer literals representing the value 42
const i32 FORTY_TWO_DEC = 42
const i32 FORTY_TWO_HEX = 0x2A

struct RadixCheck {
  1: required i32 decimalValue = FORTY_TWO_DEC,
  2: required i32 hexValue = FORTY_TWO_HEX,
}
