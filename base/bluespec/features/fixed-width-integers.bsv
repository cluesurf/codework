Int#(8) small = 127;
UInt#(16) port = 65535;
Int#(64) counter = 1000000000000;

Integer bytes8  = valueOf(SizeOf#(Int#(8))) / 8;   // 1
Integer bytes16 = valueOf(SizeOf#(UInt#(16))) / 8; // 2
Integer bytes64 = valueOf(SizeOf#(Int#(64))) / 8;  // 8
