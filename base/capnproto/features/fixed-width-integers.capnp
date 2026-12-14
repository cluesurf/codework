@0xd79f58b2b3fb0de2;

struct FixedWidthSample {
  small @0 :Int8 = 127;
  port @1 :UInt16 = 65535;
  counter @2 :Int64 = 1000000000000;
}

struct FixedWidthSizes {
  int8Bytes @0 :UInt8 = 1;
  uint16Bytes @1 :UInt8 = 2;
  int64Bytes @2 :UInt8 = 8;
}

const sampleNumbers :FixedWidthSample = (
  small = 127,
  port = 65535,
  counter = 1000000000000
);

const expectedByteSizes :FixedWidthSizes = ();
