% Binary (0b), octal (0o), and hexadecimal (0x) integer literals parse to the same value.
int: from_binary = 0b101010;
int: from_octal = 0o52;
int: from_hex = 0x2A;

bool: all_equal = (from_binary == 42 /\ from_octal == 42 /\ from_hex == 42);
constraint assert(all_equal, "all three radix literals must equal 42");

solve satisfy;
output [
  "0b101010 = ", show(from_binary), "\n",
  "0o52 = ", show(from_octal), "\n",
  "0x2A = ", show(from_hex), "\n"
];
