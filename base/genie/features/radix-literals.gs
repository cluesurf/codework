[indent=4]

init
    binary_val : int = 0b101010
    octal_val : int = 0o52
    hex_val : int = 0x2A
    assert (binary_val == 42 and octal_val == 42 and hex_val == 42)
    print ("%d %d %d", binary_val, octal_val, hex_val)
