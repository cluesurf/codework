const small: int(8) = 127;
const port: uint(16) = 65535;
const counter: int(64) = 1_000_000_000_000;

assert(numBytes(int(8)) == 1 && small == max(int(8)));
assert(numBytes(uint(16)) == 2 && port == max(uint(16)));
assert(numBytes(int(64)) == 8);

writeln("int(8)=", small, " bytes=", numBytes(int(8)));
writeln("uint(16)=", port, " bytes=", numBytes(uint(16)));
writeln("int(64)=", counter, " bytes=", numBytes(int(64)));
