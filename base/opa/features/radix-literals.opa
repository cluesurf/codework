binary = 0b101010;
octal = 0o52;
hexadecimal = 0x2A;

allEqual = (binary == 42) && (octal == 42) && (hexadecimal == 42);
println("{binary}, {octal}, {hexadecimal}, equal={allEqual}");
