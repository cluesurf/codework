# Base R supports native 0x hexadecimal literals and parses binary/octal via strtoi().
hex_value <- 0x2AL
binary_value <- strtoi("101010", base = 2L)
octal_value <- strtoi("52", base = 8L)

print(c(binary = binary_value, octal = octal_value, hex = hex_value))
print(binary_value == octal_value && octal_value == hex_value && hex_value == 42L)
