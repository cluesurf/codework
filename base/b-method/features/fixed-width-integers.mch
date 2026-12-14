MACHINE FixedWidth
DEFINITIONS
  Int8 == -128..127;
  UInt16 == 0..65535;
  Int64 == -(2 ** 63)..(2 ** 63 - 1)
CONSTANTS small, port, counter, byteSizes
PROPERTIES
  small : Int8 & small = 127 &
  port : UInt16 & port = 65535 &
  counter : Int64 & counter = 1000000000000 &
  byteSizes = [1, 2, 8]
END
