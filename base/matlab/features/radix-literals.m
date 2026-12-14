% MATLAB supports 0b binary and 0x hex literals natively and base2dec for octal
binaryVal = 0b101010;
octalVal = base2dec("52", 8);
hexVal = 0x2A;

assert(double(binaryVal) == 42);
assert(octalVal == 42);
assert(double(hexVal) == 42);
assert(double(binaryVal) == octalVal && octalVal == double(hexVal));
