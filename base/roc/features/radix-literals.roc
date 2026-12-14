module [binary_val, octal_val, hex_val]

binary_val : U64
binary_val = 0b101010

octal_val : U64
octal_val = 0o52

hex_val : U64
hex_val = 0x2A

expect binary_val == 42
expect octal_val == 42
expect hex_val == 42
