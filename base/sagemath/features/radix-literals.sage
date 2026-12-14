# SageMath parses binary, octal, and hexadecimal literals into exact Integers.
binary_value = 0b101010
octal_value = 0o52
hexadecimal_value = 0x2A

assert binary_value == octal_value == hexadecimal_value == 42
print(binary_value, octal_value, hexadecimal_value)
