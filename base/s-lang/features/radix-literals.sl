% Binary (0b), octal (leading 0), and hexadecimal (0x) integer literals
variable in_binary = 0b101010;
variable in_octal = 052;
variable in_hex = 0x2A;

variable all_equal = (in_binary == 42) && (in_octal == 42) && (in_hex == 42);
vmessage("bin=%d oct=%d hex=%d equal=%d", in_binary, in_octal, in_hex, all_equal);
