* Exact integer domain bounds matching 8-bit, 16-bit, and 64-bit ranges
Integer Variable smallInt, portNum;
Scalar counter / 1000000000000 /;
smallInt.lo = -128; smallInt.up = 127;   smallInt.l = 127;
portNum.lo  = 0;    portNum.up  = 65535; portNum.l  = 65535;
Parameter byteSize(*) / int8 1, uint16 2, int64 8 /;
Display smallInt.l, portNum.l, counter, byteSize;
