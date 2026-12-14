const bin = 0b101010;
const oct = 0o52;
const hex = 0x2A;

assert(bin == 42 && oct == 42 && hex == 42);
assert(bin == oct && oct == hex);
writeln((bin, oct, hex));
