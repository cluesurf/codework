type Int8 = { int value, int bytes }
type UInt16 = { int value, int bytes }
type Int64 = { int value, int bytes }

function Int8 makeInt8(int v) {
  clamped = if (v > 127) { 127 } else { if (v < -128) { -128 } else { v } };
  { value: clamped, bytes: 1 }
}

function UInt16 makeUInt16(int v) {
  clamped = if (v > 65535) { 65535 } else { if (v < 0) { 0 } else { v } };
  { value: clamped, bytes: 2 }
}

// Opa's native int is a fixed-width 64-bit signed integer (8 bytes).
Int8 small = makeInt8(127);
UInt16 port = makeUInt16(65535);
Int64 counter = { value: 1000000000000, bytes: 8 };

println("Int8={small.value} ({small.bytes}B)");
println("UInt16={port.value} ({port.bytes}B)");
println("Int64={counter.value} ({counter.bytes}B)");
