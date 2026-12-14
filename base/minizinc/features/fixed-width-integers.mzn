% MiniZinc `int` is 64-bit signed; narrower fixed-width domains use exact range types.
type Int8 = -128..127;
type UInt16 = 0..65535;
type Int64 = int;

Int8: small = 127;
UInt16: port = 65535;
Int64: counter = 1_000_000_000_000;

constraint assert(small == 127 /\ port == 65535, "fixed-width bounds check failed");

solve satisfy;
output [
  "Int8 small = ", show(small), " (1 byte)\n",
  "UInt16 port = ", show(port), " (2 bytes)\n",
  "Int64 counter = ", show(counter), " (8 bytes)\n"
];
